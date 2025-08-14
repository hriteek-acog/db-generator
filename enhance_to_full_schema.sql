-- Complete Database Enhancement to Match Schema Overview
-- Author: Healthcare Intelligence Enhancement
-- Date: August 14, 2025
-- Purpose: Transform existing database to match the comprehensive schema

-- ========================================
-- STEP 1: CREATE MISSING BASE TABLES
-- ========================================

-- 1. Create hospitals master table from cost_reports
CREATE TABLE IF NOT EXISTS hospitals AS
SELECT DISTINCT
    provider_ccn,
    hospital_name,
    city,
    state_code,
    medicare_cbsa_number
FROM cost_reports 
WHERE provider_ccn IS NOT NULL;

-- 2. Create BLS area mapping reference table
CREATE TABLE IF NOT EXISTS bls_area_mapping AS
SELECT DISTINCT
    area_code AS bls_area_code,
    area_title AS bls_area_title,
    area_type,
    'US' AS state_code,  -- Will be enhanced based on area analysis
    CASE 
        WHEN area_type = 1 THEN 'National'
        WHEN area_type = 2 THEN 'State' 
        WHEN area_type = 3 THEN 'Metropolitan'
        WHEN area_type = 4 THEN 'Metropolitan Division'
        WHEN area_type = 5 THEN 'Nonmetropolitan'
        ELSE 'Other'
    END AS area_level,
    CASE 
        WHEN area_type = 1 THEN 1.00  -- National
        WHEN area_type = 2 THEN 0.60  -- State fallback
        WHEN area_type = 3 THEN 0.95  -- Metropolitan (high confidence)
        WHEN area_type = 4 THEN 0.85  -- Metropolitan Division
        WHEN area_type = 5 THEN 0.70  -- Nonmetropolitan
        ELSE 0.50
    END AS confidence_score
FROM nursing_wages;

-- 3. Create hospital_bls_mapping table with intelligent mapping
CREATE TABLE IF NOT EXISTS hospital_bls_mapping AS
WITH cbsa_mapping AS (
    -- Direct CBSA matches
    SELECT DISTINCT
        h.provider_ccn,
        h.hospital_name,
        h.state_code,
        h.city,
        '' AS county,  -- Will be populated if available
        h.medicare_cbsa_number,
        nw.area_code AS bls_area_code,
        nw.area_title AS bls_area_title,
        CASE 
            WHEN nw.area_type = 3 THEN 'Metropolitan'
            WHEN nw.area_type = 4 THEN 'Metropolitan Division'
            ELSE 'Other'
        END AS area_level,
        'DIRECT_CBSA_MATCH' AS mapping_method,
        1 AS mapping_priority,
        0.95 AS confidence_score,
        'Direct CBSA number match' AS mapping_notes
    FROM hospitals h
    INNER JOIN nursing_wages nw ON h.medicare_cbsa_number = nw.area_code
    WHERE h.medicare_cbsa_number IS NOT NULL 
      AND h.medicare_cbsa_number != ''
      AND nw.area_type IN (3, 4)  -- Metropolitan areas
),
state_fallback AS (
    -- State-level fallback for unmapped hospitals
    SELECT DISTINCT
        h.provider_ccn,
        h.hospital_name,
        h.state_code,
        h.city,
        '' AS county,
        h.medicare_cbsa_number,
        nw.area_code AS bls_area_code,
        nw.area_title AS bls_area_title,
        'State' AS area_level,
        'STATE_FALLBACK' AS mapping_method,
        2 AS mapping_priority,
        0.60 AS confidence_score,
        'State-level fallback mapping' AS mapping_notes
    FROM hospitals h
    INNER JOIN nursing_wages nw ON h.state_code = SUBSTR(nw.area_title, -2, 2)
    WHERE h.provider_ccn NOT IN (SELECT provider_ccn FROM cbsa_mapping)
      AND nw.area_type = 2  -- State level
),
pattern_matching AS (
    -- Pattern matching for city names in metropolitan areas
    SELECT DISTINCT
        h.provider_ccn,
        h.hospital_name,
        h.state_code,
        h.city,
        '' AS county,
        h.medicare_cbsa_number,
        nw.area_code AS bls_area_code,
        nw.area_title AS bls_area_title,
        'Metropolitan' AS area_level,
        'CBSA_PATTERN_MATCH' AS mapping_method,
        3 AS mapping_priority,
        0.85 AS confidence_score,
        'City pattern matching in CBSA name' AS mapping_notes
    FROM hospitals h
    INNER JOIN nursing_wages nw ON UPPER(nw.area_title) LIKE '%' || UPPER(h.city) || '%'
    WHERE h.provider_ccn NOT IN (
        SELECT provider_ccn FROM cbsa_mapping 
        UNION 
        SELECT provider_ccn FROM state_fallback
    )
    AND nw.area_type = 3  -- Metropolitan areas
    AND LENGTH(h.city) > 3  -- Avoid short city names that might cause false matches
)
SELECT 
    ROW_NUMBER() OVER (ORDER BY provider_ccn, mapping_priority) AS mapping_id,
    provider_ccn,
    hospital_name,
    state_code,
    city,
    county,
    medicare_cbsa_number,
    bls_area_code,
    bls_area_title,
    area_level,
    mapping_method,
    mapping_priority,
    confidence_score,
    mapping_notes,
    CURRENT_TIMESTAMP AS created_date
FROM (
    SELECT * FROM cbsa_mapping
    UNION ALL
    SELECT * FROM state_fallback
    UNION ALL
    SELECT * FROM pattern_matching
)
ORDER BY provider_ccn, mapping_priority;

-- ========================================
-- STEP 2: CREATE ANALYTICAL VIEWS
-- ========================================

-- 1. Hospital Derived Metrics View
CREATE OR REPLACE VIEW hospital_derived_metrics AS
SELECT 
    cr.*,
    -- Contract labor metrics
    CASE 
        WHEN cr.number_of_beds > 0 AND cr.contract_labor_direct_patient_care IS NOT NULL
        THEN cr.contract_labor_direct_patient_care / NULLIF(cr.number_of_beds, 0)
        ELSE NULL 
    END AS contract_per_bed,
    
    -- Occupancy rate
    CASE 
        WHEN cr.total_bed_days_available > 0 AND cr.total_days_all_titles IS NOT NULL
        THEN (cr.total_days_all_titles * 1.0) / NULLIF(cr.total_bed_days_available, 0)
        ELSE NULL 
    END AS occupancy_rate,
    
    -- Contract labor percentage of payroll
    CASE 
        WHEN cr.total_salaries_from_worksheet_a > 0 AND cr.contract_labor_direct_patient_care IS NOT NULL
        THEN (cr.contract_labor_direct_patient_care * 1.0) / NULLIF(cr.total_salaries_from_worksheet_a, 0)
        ELSE NULL 
    END AS contract_pct_of_payroll,
    
    -- Employer burden ratio estimation
    CASE 
        WHEN cr.wage_related_costs_core > 0 AND cr.total_salaries_from_worksheet_a > 0
        THEN (cr.wage_related_costs_core * 1.0) / NULLIF(cr.total_salaries_from_worksheet_a, 0)
        ELSE 0.25  -- Default assumption of 25% burden
    END AS employer_burden_ratio,
    
    -- Total burden-adjusted wage cost estimation
    CASE 
        WHEN cr.total_salaries_from_worksheet_a IS NOT NULL
        THEN cr.total_salaries_from_worksheet_a * (1 + 
            CASE 
                WHEN cr.wage_related_costs_core > 0 AND cr.total_salaries_from_worksheet_a > 0
                THEN (cr.wage_related_costs_core * 1.0) / NULLIF(cr.total_salaries_from_worksheet_a, 0)
                ELSE 0.25
            END
        )
        ELSE NULL 
    END AS bwork_cost_est,
    
    -- Estimated contract hours (assuming $80/hour average)
    CASE 
        WHEN cr.contract_labor_direct_patient_care > 0
        THEN cr.contract_labor_direct_patient_care / 80.0
        ELSE NULL 
    END AS estimated_contract_hours,
    
    -- Estimated contract hourly rate
    CASE 
        WHEN cr.contract_labor_direct_patient_care > 0 AND cr.fte_employees_on_payroll > 0
        THEN cr.contract_labor_direct_patient_care / NULLIF((cr.fte_employees_on_payroll * 2080), 0)
        ELSE NULL 
    END AS estimated_contract_hourly
    
FROM cost_reports cr;

-- 2. Hospital Metrics Enhanced View
CREATE OR REPLACE VIEW hospital_metrics_enhanced AS
SELECT 
    hdm.*,
    -- Medicaid revenue percentage
    CASE 
        WHEN hdm.total_patient_revenue > 0 AND hdm.net_revenue_from_medicaid IS NOT NULL
        THEN (hdm.net_revenue_from_medicaid * 1.0) / NULLIF(hdm.total_patient_revenue, 0) * 100
        ELSE NULL 
    END AS medicaid_revenue_pct
FROM hospital_derived_metrics hdm;

-- 3. Segmentation Thresholds View
CREATE OR REPLACE VIEW segmentation_thresholds AS
SELECT 
    'Contract Labor Thresholds' AS metric_category,
    PERCENTILE_CONT(0.90) WITHIN GROUP (ORDER BY contract_pct_of_payroll) AS contract_90th_percentile,
    PERCENTILE_CONT(0.70) WITHIN GROUP (ORDER BY contract_pct_of_payroll) AS contract_70th_percentile,
    PERCENTILE_CONT(0.70) WITHIN GROUP (ORDER BY occupancy_rate) AS occupancy_70th_percentile,
    PERCENTILE_CONT(0.70) WITHIN GROUP (ORDER BY net_patient_revenue) AS revenue_70th_percentile,
    PERCENTILE_CONT(0.70) WITHIN GROUP (ORDER BY medicaid_revenue_pct) AS medicaid_70th_percentile
FROM hospital_metrics_enhanced
WHERE contract_pct_of_payroll IS NOT NULL
  AND occupancy_rate IS NOT NULL
  AND net_patient_revenue IS NOT NULL;

-- 4. Hospital Segments View
CREATE OR REPLACE VIEW hospital_segments AS
WITH thresholds AS (
    SELECT * FROM segmentation_thresholds
),
segmented_hospitals AS (
    SELECT 
        hme.*,
        t.contract_90th_percentile,
        t.contract_70th_percentile,
        t.occupancy_70th_percentile,
        t.revenue_70th_percentile,
        t.medicaid_70th_percentile,
        
        -- Calculate deciles for contract reliance
        NTILE(10) OVER (ORDER BY hme.contract_pct_of_payroll) AS contract_decile,
        
        -- Segment classification logic
        CASE 
            WHEN hme.contract_pct_of_payroll >= t.contract_90th_percentile 
            THEN 'High Contract Reliance (Top Decile)'
            
            WHEN hme.contract_pct_of_payroll >= t.contract_70th_percentile 
                 AND hme.occupancy_rate >= t.occupancy_70th_percentile
            THEN 'High Occupancy & High Contract'
            
            WHEN hme.contract_pct_of_payroll >= t.contract_70th_percentile 
                 AND hme.net_patient_revenue >= t.revenue_70th_percentile
            THEN 'High Revenue & High Contract (Good Target)'
            
            WHEN hme.contract_pct_of_payroll >= t.contract_70th_percentile 
                 AND hme.medicaid_revenue_pct >= t.medicaid_70th_percentile
            THEN 'High Medicaid & High Contract (Risky but Urgent)'
            
            WHEN hme.contract_pct_of_payroll BETWEEN t.contract_70th_percentile * 0.5 AND t.contract_70th_percentile
            THEN 'Moderate Contract Users'
            
            ELSE 'Low Contract Priority'
        END AS segment_classification,
        
        -- Risk profile assessment
        CASE 
            WHEN hme.medicaid_revenue_pct >= t.medicaid_70th_percentile THEN 'High'
            WHEN hme.medicaid_revenue_pct >= t.medicaid_70th_percentile * 0.5 THEN 'Medium'
            ELSE 'Low'
        END AS risk_profile,
        
        -- Market opportunity score (1-100)
        LEAST(100, GREATEST(1, 
            (COALESCE(hme.contract_pct_of_payroll, 0) * 0.3) +
            (COALESCE(hme.occupancy_rate, 0) * 100 * 0.2) +
            (COALESCE(hme.net_patient_revenue, 0) / 1000000 * 0.3) +
            (CASE WHEN hme.medicaid_revenue_pct < t.medicaid_70th_percentile THEN 20 ELSE 5 END) +
            (COALESCE(hme.number_of_beds, 0) / 10 * 0.2)
        )) AS market_opportunity_score
        
    FROM hospital_metrics_enhanced hme
    CROSS JOIN thresholds t
    WHERE hme.contract_pct_of_payroll IS NOT NULL
      AND hme.fiscal_year_end_date >= '2020-01-01'  -- Recent data only
)
SELECT * FROM segmented_hospitals;

-- 5. Segment Analytics View
CREATE OR REPLACE VIEW segment_analytics AS
SELECT 
    segment_classification,
    COUNT(*) AS hospital_count,
    ROUND(AVG(contract_pct_of_payroll), 2) AS avg_contract_percentage,
    ROUND(AVG(occupancy_rate), 3) AS avg_occupancy_rate,
    ROUND(AVG(net_patient_revenue) / 1000000, 1) AS avg_net_revenue_millions,
    ROUND(SUM(contract_labor_direct_patient_care) / 1000000, 1) AS total_segment_contract_spending_millions,
    ROUND(AVG(market_opportunity_score), 1) AS avg_market_opportunity_score,
    ROUND(AVG(medicaid_revenue_pct), 2) AS avg_medicaid_percentage
FROM hospital_segments
GROUP BY segment_classification
ORDER BY avg_market_opportunity_score DESC;

-- 6. Hospital Market Intelligence View
CREATE OR REPLACE VIEW hospital_market_intelligence AS
SELECT 
    hs.*,
    hbm.bls_area_code,
    hbm.bls_area_title,
    hbm.mapping_method,
    hbm.confidence_score AS mapping_confidence,
    
    -- Add nursing wage context
    nw.mean_annual_wage AS local_nursing_wage,
    nw.median_annual_wage AS median_nursing_wage,
    nw.total_employment AS local_nursing_employment,
    nw.year AS wage_data_year
    
FROM hospital_segments hs
LEFT JOIN hospital_bls_mapping hbm ON hs.provider_ccn = hbm.provider_ccn
LEFT JOIN nursing_wages nw ON hbm.bls_area_code = nw.area_code 
    AND nw.year = (SELECT MAX(year) FROM nursing_wages WHERE area_code = nw.area_code);

-- 7. Market Intelligence Summary View  
CREATE OR REPLACE VIEW market_intelligence AS
SELECT 
    provider_ccn,
    hospital_name,
    city,
    state_code,
    segment_classification,
    risk_profile,
    market_opportunity_score,
    contract_pct_of_payroll,
    occupancy_rate,
    net_patient_revenue,
    number_of_beds,
    bls_area_title,
    mapping_confidence,
    local_nursing_wage,
    median_nursing_wage
FROM hospital_market_intelligence
WHERE mapping_confidence >= 0.60  -- Only include reliable mappings
ORDER BY market_opportunity_score DESC;

-- 8. Update existing nursing_market_analysis view
CREATE OR REPLACE VIEW nursing_market_analysis AS
SELECT 
    nw.area_code,
    nw.area_title,
    nw.year,
    nw.total_employment,
    nw.mean_annual_wage,
    nw.median_annual_wage,
    nw.percentile_10th_annual_wage,
    nw.percentile_90th_annual_wage,
    
    -- Calculate wage spread
    (nw.percentile_90th_annual_wage - nw.percentile_10th_annual_wage) AS wage_spread,
    
    -- Count hospitals in this area
    COUNT(DISTINCT hbm.provider_ccn) AS hospitals_in_area,
    
    -- Average hospital metrics for this area
    ROUND(AVG(hmi.contract_pct_of_payroll), 2) AS avg_area_contract_pct,
    ROUND(AVG(hmi.occupancy_rate), 3) AS avg_area_occupancy,
    ROUND(AVG(hmi.market_opportunity_score), 1) AS avg_area_opportunity_score
    
FROM nursing_wages nw
LEFT JOIN hospital_bls_mapping hbm ON nw.area_code = hbm.bls_area_code
LEFT JOIN hospital_market_intelligence hmi ON hbm.provider_ccn = hmi.provider_ccn
GROUP BY nw.area_code, nw.area_title, nw.year, nw.total_employment, 
         nw.mean_annual_wage, nw.median_annual_wage, 
         nw.percentile_10th_annual_wage, nw.percentile_90th_annual_wage
ORDER BY avg_area_opportunity_score DESC NULLS LAST;

-- ========================================
-- STEP 3: CREATE SUMMARY STATISTICS
-- ========================================

-- Display completion statistics
SELECT 'Database Enhancement Complete' AS status;

SELECT 
    'Table Creation Summary' AS section,
    'Base Tables' AS category,
    COUNT(*) AS table_count
FROM information_schema.tables 
WHERE table_schema = 'main' AND table_type = 'BASE TABLE'
UNION ALL
SELECT 
    'View Creation Summary' AS section,
    'Analytical Views' AS category,
    COUNT(*) AS view_count
FROM information_schema.tables 
WHERE table_schema = 'main' AND table_type = 'VIEW';

-- Hospital-BLS mapping coverage
SELECT 
    'Mapping Coverage Analysis' AS section,
    mapping_method,
    COUNT(*) AS hospital_count,
    ROUND(AVG(confidence_score), 3) AS avg_confidence,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM hospital_bls_mapping
GROUP BY mapping_method
ORDER BY avg_confidence DESC;

-- Segment distribution
SELECT 
    'Hospital Segmentation Summary' AS section,
    segment_classification,
    hospital_count,
    ROUND(hospital_count * 100.0 / SUM(hospital_count) OVER (), 1) AS percentage
FROM segment_analytics
ORDER BY hospital_count DESC;

-- Data quality summary
SELECT 
    'Data Quality Summary' AS section,
    'Contract Labor Data' AS metric,
    COUNT(*) AS total_records,
    COUNT(contract_labor_direct_patient_care) AS complete_records,
    ROUND(COUNT(contract_labor_direct_patient_care) * 100.0 / COUNT(*), 1) AS completeness_pct
FROM cost_reports
UNION ALL
SELECT 
    'Data Quality Summary' AS section,
    'BLS Mapping' AS metric,
    COUNT(DISTINCT h.provider_ccn) AS total_hospitals,
    COUNT(DISTINCT hbm.provider_ccn) AS mapped_hospitals,
    ROUND(COUNT(DISTINCT hbm.provider_ccn) * 100.0 / COUNT(DISTINCT h.provider_ccn), 1) AS mapping_coverage_pct
FROM hospitals h
LEFT JOIN hospital_bls_mapping hbm ON h.provider_ccn = hbm.provider_ccn;

SELECT 'Schema enhancement completed successfully!' AS final_status;
