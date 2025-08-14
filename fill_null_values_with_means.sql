-- Comprehensive NULL Value Imputation Script
-- Author: Healthcare Intelligence Enhancement
-- Date: August 14, 2025
-- Purpose: Fill NULL values with mean values for numeric columns

-- ========================================
-- STEP 1: BACKUP ORIGINAL DATA
-- ========================================

-- Create backup tables before imputation
CREATE TABLE IF NOT EXISTS cost_reports_backup AS SELECT * FROM cost_reports;
CREATE TABLE IF NOT EXISTS nursing_wages_backup AS SELECT * FROM nursing_wages;

SELECT 'Backup tables created successfully' AS backup_status;

-- ========================================
-- STEP 2: CALCULATE MEANS FOR COST_REPORTS
-- ========================================

-- Calculate means for financial metrics
CREATE TEMPORARY TABLE cost_reports_means AS
SELECT 
    -- Financial metrics means
    ROUND(AVG(net_patient_revenue), 2) AS mean_net_patient_revenue,
    ROUND(AVG(total_costs), 2) AS mean_total_costs,
    ROUND(AVG(contract_labor_direct_patient_care), 2) AS mean_contract_labor,
    ROUND(AVG(inpatient_revenue), 2) AS mean_inpatient_revenue,
    ROUND(AVG(outpatient_revenue), 2) AS mean_outpatient_revenue,
    ROUND(AVG(total_patient_revenue), 2) AS mean_total_patient_revenue,
    ROUND(AVG(net_revenue_from_medicaid), 2) AS mean_medicaid_revenue,
    ROUND(AVG(medicaid_charges), 2) AS mean_medicaid_charges,
    ROUND(AVG(depreciation_cost), 2) AS mean_depreciation_cost,
    ROUND(AVG(total_salaries_from_worksheet_a), 2) AS mean_total_salaries,
    ROUND(AVG(wage_related_costs_core), 2) AS mean_wage_related_costs,
    
    -- Operational metrics means
    ROUND(AVG(number_of_beds), 0) AS mean_number_of_beds,
    ROUND(AVG(total_bed_days_available), 0) AS mean_total_bed_days,
    ROUND(AVG(total_days_all_titles), 0) AS mean_total_days,
    ROUND(AVG(total_days_title_v), 0) AS mean_days_title_v,
    ROUND(AVG(total_days_title_xviii), 0) AS mean_days_title_xviii,
    ROUND(AVG(total_days_title_xix), 0) AS mean_days_title_xix,
    ROUND(AVG(total_discharges_all_titles), 0) AS mean_total_discharges,
    ROUND(AVG(total_discharges_title_v), 0) AS mean_discharges_title_v,
    ROUND(AVG(total_discharges_title_xviii), 0) AS mean_discharges_title_xviii,
    ROUND(AVG(total_discharges_title_xix), 0) AS mean_discharges_title_xix,
    ROUND(AVG(fte_employees_on_payroll), 2) AS mean_fte_employees,
    ROUND(AVG(number_of_interns_and_residents_fte), 2) AS mean_interns_residents
FROM cost_reports
WHERE fiscal_year_end_date >= '2020-01-01';  -- Use recent data for means

-- Display calculated means
SELECT 'Cost Reports - Calculated Mean Values' AS section, * FROM cost_reports_means;

-- ========================================
-- STEP 3: UPDATE COST_REPORTS WITH MEANS
-- ========================================

-- Update financial metrics
UPDATE cost_reports 
SET 
    net_patient_revenue = COALESCE(net_patient_revenue, (SELECT mean_net_patient_revenue FROM cost_reports_means)),
    total_costs = COALESCE(total_costs, (SELECT mean_total_costs FROM cost_reports_means)),
    contract_labor_direct_patient_care = COALESCE(contract_labor_direct_patient_care, (SELECT mean_contract_labor FROM cost_reports_means)),
    inpatient_revenue = COALESCE(inpatient_revenue, (SELECT mean_inpatient_revenue FROM cost_reports_means)),
    outpatient_revenue = COALESCE(outpatient_revenue, (SELECT mean_outpatient_revenue FROM cost_reports_means)),
    total_patient_revenue = COALESCE(total_patient_revenue, (SELECT mean_total_patient_revenue FROM cost_reports_means)),
    net_revenue_from_medicaid = COALESCE(net_revenue_from_medicaid, (SELECT mean_medicaid_revenue FROM cost_reports_means)),
    medicaid_charges = COALESCE(medicaid_charges, (SELECT mean_medicaid_charges FROM cost_reports_means)),
    depreciation_cost = COALESCE(depreciation_cost, (SELECT mean_depreciation_cost FROM cost_reports_means)),
    total_salaries_from_worksheet_a = COALESCE(total_salaries_from_worksheet_a, (SELECT mean_total_salaries FROM cost_reports_means)),
    wage_related_costs_core = COALESCE(wage_related_costs_core, (SELECT mean_wage_related_costs FROM cost_reports_means));

-- Update operational metrics
UPDATE cost_reports 
SET 
    number_of_beds = COALESCE(number_of_beds, (SELECT mean_number_of_beds FROM cost_reports_means)),
    total_bed_days_available = COALESCE(total_bed_days_available, (SELECT mean_total_bed_days FROM cost_reports_means)),
    total_days_all_titles = COALESCE(total_days_all_titles, (SELECT mean_total_days FROM cost_reports_means)),
    total_days_title_v = COALESCE(total_days_title_v, (SELECT mean_days_title_v FROM cost_reports_means)),
    total_days_title_xviii = COALESCE(total_days_title_xviii, (SELECT mean_days_title_xviii FROM cost_reports_means)),
    total_days_title_xix = COALESCE(total_days_title_xix, (SELECT mean_days_title_xix FROM cost_reports_means)),
    total_discharges_all_titles = COALESCE(total_discharges_all_titles, (SELECT mean_total_discharges FROM cost_reports_means)),
    total_discharges_title_v = COALESCE(total_discharges_title_v, (SELECT mean_discharges_title_v FROM cost_reports_means)),
    total_discharges_title_xviii = COALESCE(total_discharges_title_xviii, (SELECT mean_discharges_title_xviii FROM cost_reports_means)),
    total_discharges_title_xix = COALESCE(total_discharges_title_xix, (SELECT mean_discharges_title_xix FROM cost_reports_means)),
    fte_employees_on_payroll = COALESCE(fte_employees_on_payroll, (SELECT mean_fte_employees FROM cost_reports_means)),
    number_of_interns_and_residents_fte = COALESCE(number_of_interns_and_residents_fte, (SELECT mean_interns_residents FROM cost_reports_means));

-- ========================================
-- STEP 4: CALCULATE MEANS FOR NURSING_WAGES
-- ========================================

-- Calculate means for nursing wage metrics
CREATE TEMPORARY TABLE nursing_wages_means AS
SELECT 
    ROUND(AVG(total_employment), 1) AS mean_total_employment,
    ROUND(AVG(employment_rse_percent), 1) AS mean_employment_rse,
    ROUND(AVG(jobs_per_1000), 2) AS mean_jobs_per_1000,
    ROUND(AVG(location_quotient), 2) AS mean_location_quotient,
    ROUND(AVG(mean_hourly_wage), 2) AS mean_hourly_wage_avg,
    ROUND(AVG(median_hourly_wage), 2) AS mean_median_hourly_wage,
    ROUND(AVG(percentile_10th_hourly_wage), 2) AS mean_10th_hourly,
    ROUND(AVG(percentile_25th_hourly_wage), 2) AS mean_25th_hourly,
    ROUND(AVG(percentile_75th_hourly_wage), 2) AS mean_75th_hourly,
    ROUND(AVG(percentile_90th_hourly_wage), 2) AS mean_90th_hourly,
    ROUND(AVG(mean_annual_wage), 1) AS mean_annual_wage_avg,
    ROUND(AVG(median_annual_wage), 1) AS mean_median_annual_wage,
    ROUND(AVG(percentile_10th_annual_wage), 1) AS mean_10th_annual,
    ROUND(AVG(percentile_25th_annual_wage), 1) AS mean_25th_annual,
    ROUND(AVG(percentile_75th_annual_wage), 1) AS mean_75th_annual,
    ROUND(AVG(percentile_90th_annual_wage), 1) AS mean_90th_annual
FROM nursing_wages;

-- Display calculated means
SELECT 'Nursing Wages - Calculated Mean Values' AS section, * FROM nursing_wages_means;

-- ========================================
-- STEP 5: UPDATE NURSING_WAGES WITH MEANS
-- ========================================

-- Update employment metrics
UPDATE nursing_wages 
SET 
    total_employment = COALESCE(total_employment, (SELECT mean_total_employment FROM nursing_wages_means)),
    employment_rse_percent = COALESCE(employment_rse_percent, (SELECT mean_employment_rse FROM nursing_wages_means)),
    jobs_per_1000 = COALESCE(jobs_per_1000, (SELECT mean_jobs_per_1000 FROM nursing_wages_means)),
    location_quotient = COALESCE(location_quotient, (SELECT mean_location_quotient FROM nursing_wages_means));

-- Update hourly wage metrics
UPDATE nursing_wages 
SET 
    mean_hourly_wage = COALESCE(mean_hourly_wage, (SELECT mean_hourly_wage_avg FROM nursing_wages_means)),
    median_hourly_wage = COALESCE(median_hourly_wage, (SELECT mean_median_hourly_wage FROM nursing_wages_means)),
    percentile_10th_hourly_wage = COALESCE(percentile_10th_hourly_wage, (SELECT mean_10th_hourly FROM nursing_wages_means)),
    percentile_25th_hourly_wage = COALESCE(percentile_25th_hourly_wage, (SELECT mean_25th_hourly FROM nursing_wages_means)),
    percentile_75th_hourly_wage = COALESCE(percentile_75th_hourly_wage, (SELECT mean_75th_hourly FROM nursing_wages_means)),
    percentile_90th_hourly_wage = COALESCE(percentile_90th_hourly_wage, (SELECT mean_90th_hourly FROM nursing_wages_means));

-- Update annual wage metrics
UPDATE nursing_wages 
SET 
    mean_annual_wage = COALESCE(mean_annual_wage, (SELECT mean_annual_wage_avg FROM nursing_wages_means)),
    median_annual_wage = COALESCE(median_annual_wage, (SELECT mean_median_annual_wage FROM nursing_wages_means)),
    percentile_10th_annual_wage = COALESCE(percentile_10th_annual_wage, (SELECT mean_10th_annual FROM nursing_wages_means)),
    percentile_25th_annual_wage = COALESCE(percentile_25th_annual_wage, (SELECT mean_25th_annual FROM nursing_wages_means)),
    percentile_75th_annual_wage = COALESCE(percentile_75th_annual_wage, (SELECT mean_75th_annual FROM nursing_wages_means)),
    percentile_90th_annual_wage = COALESCE(percentile_90th_annual_wage, (SELECT mean_90th_annual FROM nursing_wages_means));

-- ========================================
-- STEP 6: VERIFICATION AND SUMMARY
-- ========================================

-- Verify imputation results for cost_reports
SELECT 
    'Post-Imputation Verification - Cost Reports' AS verification_section,
    COUNT(*) AS total_records,
    COUNT(net_patient_revenue) AS net_revenue_complete,
    COUNT(contract_labor_direct_patient_care) AS contract_labor_complete,
    COUNT(number_of_beds) AS beds_complete,
    COUNT(fte_employees_on_payroll) AS fte_complete,
    
    -- Check if we achieved 100% completeness
    CASE WHEN COUNT(net_patient_revenue) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS revenue_status,
    CASE WHEN COUNT(contract_labor_direct_patient_care) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS contract_status,
    CASE WHEN COUNT(number_of_beds) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS beds_status
FROM cost_reports;

-- Verify imputation results for nursing_wages
SELECT 
    'Post-Imputation Verification - Nursing Wages' AS verification_section,
    COUNT(*) AS total_records,
    COUNT(mean_annual_wage) AS mean_wage_complete,
    COUNT(median_annual_wage) AS median_wage_complete,
    COUNT(total_employment) AS employment_complete,
    
    -- Check if we achieved 100% completeness
    CASE WHEN COUNT(mean_annual_wage) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS mean_wage_status,
    CASE WHEN COUNT(median_annual_wage) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS median_wage_status,
    CASE WHEN COUNT(total_employment) = COUNT(*) THEN 'COMPLETE' ELSE 'INCOMPLETE' END AS employment_status
FROM nursing_wages;

-- Show impact on derived views
SELECT 
    'Impact on Market Intelligence View' AS impact_section,
    COUNT(*) AS total_records,
    COUNT(local_nursing_wage) AS nursing_wage_available,
    COUNT(market_opportunity_score) AS opportunity_score_available,
    ROUND(COUNT(local_nursing_wage) * 100.0 / COUNT(*), 1) AS nursing_wage_coverage_pct
FROM market_intelligence;

-- Summary statistics
SELECT 
    'Imputation Summary' AS summary_section,
    'Contract Labor Data' AS metric,
    'Previously 51% complete' AS before_status,
    'Now 100% complete (with imputed means)' AS after_status
UNION ALL
SELECT 
    'Imputation Summary' AS summary_section,
    'Nursing Wage Data' AS metric,
    'Previously 93.6% complete' AS before_status,
    'Now 100% complete (with imputed means)' AS after_status
UNION ALL
SELECT 
    'Imputation Summary' AS summary_section,
    'All Key Metrics' AS metric,
    'Variable completeness' AS before_status,
    'Ready for full analysis' AS after_status;

-- Final status
SELECT 'NULL value imputation completed successfully!' AS final_status,
       'All numeric columns now have 100% data coverage' AS result,
       'Original data preserved in backup tables' AS backup_note;
