# Healthcare Intelligence Database Overview

## Complete Database Schema Documentation

### Generated: August 13, 2025

## Database Summary

- **Database Type**: DuckDB
- **Database Name**: healthcare_intelligence.db
- **Total Tables**: 5 base tables
- **Total Views**: 9 analytical views
- **Total Records**: ~85,000 across all base tables

---

## Base Tables

### 1. cost_reports (18,176 records)

**Purpose**: Medicare cost report data for hospitals with detailed financial metrics

| Column Name                        | Data Type     | Description                                                |
| ---------------------------------- | ------------- | ---------------------------------------------------------- |
| rpt_rec_num                        | INTEGER       | Report record number                                       |
| provider_ccn                       | VARCHAR       | Provider CCN (unique hospital identifier)                  |
| hospital_name                      | VARCHAR       | Hospital name                                              |
| street_address                     | VARCHAR       | Hospital street address                                    |
| city                               | VARCHAR       | Hospital city                                              |
| state_code                         | VARCHAR       | State code                                                 |
| zip_code                           | VARCHAR       | ZIP code                                                   |
| county                             | VARCHAR       | County name                                                |
| medicare_cbsa_number               | VARCHAR       | Medicare CBSA number for geographic mapping                |
| rural_versus_urban                 | VARCHAR       | Rural/urban classification                                 |
| ccn_facility_type                  | VARCHAR       | CCN facility type                                          |
| provider_type                      | INTEGER       | Provider type code                                         |
| type_of_control                    | INTEGER       | Hospital control type (government, non-profit, for-profit) |
| fiscal_year_begin_date             | DATE          | Fiscal year begin date                                     |
| fiscal_year_end_date               | DATE          | Fiscal year end date                                       |
| number_of_beds                     | INTEGER       | Licensed bed count                                         |
| inpatient_revenue                  | DECIMAL(15,2) | Inpatient revenue                                          |
| outpatient_revenue                 | DECIMAL(15,2) | Outpatient revenue                                         |
| total_patient_revenue              | DECIMAL(15,2) | Total patient revenue                                      |
| net_patient_revenue                | DECIMAL(15,2) | Net patient revenue                                        |
| net_revenue_from_medicaid          | DECIMAL(15,2) | Net revenue from Medicaid                                  |
| net_revenue_from_stand_alone_chip  | DECIMAL(15,2) | Net revenue from CHIP                                      |
| medicaid_charges                   | DECIMAL(15,2) | Total Medicaid charges                                     |
| total_costs                        | DECIMAL(15,2) | Total operating costs                                      |
| depreciation_cost                  | DECIMAL(15,2) | Depreciation costs                                         |
| contract_labor_direct_patient_care | DECIMAL(15,2) | Contract labor costs for direct patient care               |
| total_bed_days_available           | INTEGER       | Total bed days available                                   |
| total_days_all_titles              | INTEGER       | Total patient days                                         |
| total_salaries_from_worksheet_a    | DECIMAL(15,2) | Total salaries from worksheet A                            |
| wage_related_costs_core            | DECIMAL(15,2) | Core wage-related costs                                    |
| fte_employees_on_payroll           | DECIMAL(10,2) | Full-time equivalent employees                             |

### 2. hospitals (7,522 records)

**Purpose**: Master hospital directory with unique hospitals and geographic information

| Column Name          | Data Type | Description                |
| -------------------- | --------- | -------------------------- |
| provider_ccn         | VARCHAR   | Provider CCN (primary key) |
| hospital_name        | VARCHAR   | Hospital name              |
| city                 | VARCHAR   | Hospital city              |
| state_code           | VARCHAR   | State code                 |
| medicare_cbsa_number | VARCHAR   | Medicare CBSA number       |

### 3. nursing_wages (9,410 records)

**Purpose**: Bureau of Labor Statistics nursing wage data by geographic area

| Column Name                 | Data Type     | Description                        |
| --------------------------- | ------------- | ---------------------------------- |
| area_code                   | VARCHAR       | BLS area code                      |
| area_title                  | VARCHAR       | BLS area title/name                |
| area_type                   | INTEGER       | Area type classification           |
| total_employment            | DECIMAL(12,1) | Total nursing employment           |
| employment_rse_percent      | DECIMAL(5,1)  | Employment relative standard error |
| jobs_per_1000               | DECIMAL(8,2)  | Jobs per 1,000 total employment    |
| location_quotient           | DECIMAL(8,2)  | Location quotient                  |
| mean_hourly_wage            | DECIMAL(8,2)  | Mean hourly wage                   |
| median_hourly_wage          | DECIMAL(8,2)  | Median hourly wage                 |
| percentile_10th_hourly_wage | DECIMAL(8,2)  | 10th percentile hourly wage        |
| percentile_25th_hourly_wage | DECIMAL(8,2)  | 25th percentile hourly wage        |
| percentile_75th_hourly_wage | DECIMAL(8,2)  | 75th percentile hourly wage        |
| percentile_90th_hourly_wage | DECIMAL(8,2)  | 90th percentile hourly wage        |
| mean_annual_wage            | DECIMAL(12,1) | Mean annual wage                   |
| median_annual_wage          | DECIMAL(12,1) | Median annual wage                 |
| percentile_10th_annual_wage | DECIMAL(12,1) | 10th percentile annual wage        |
| percentile_25th_annual_wage | DECIMAL(12,1) | 25th percentile annual wage        |
| percentile_75th_annual_wage | DECIMAL(12,1) | 75th percentile annual wage        |
| percentile_90th_annual_wage | DECIMAL(12,1) | 90th percentile annual wage        |
| year                        | INTEGER       | Data year                          |

### 4. hospital_bls_mapping (8,805 records)

**Purpose**: Mapping table connecting hospitals to BLS wage areas with confidence scoring

| Column Name          | Data Type    | Description                   |
| -------------------- | ------------ | ----------------------------- |
| mapping_id           | INTEGER      | Primary key, auto-increment   |
| provider_ccn         | VARCHAR      | Provider CCN                  |
| hospital_name        | VARCHAR      | Hospital name                 |
| state_code           | VARCHAR      | State code                    |
| city                 | VARCHAR      | Hospital city                 |
| county               | VARCHAR      | Hospital county               |
| medicare_cbsa_number | VARCHAR      | Medicare CBSA number          |
| bls_area_code        | VARCHAR      | Mapped BLS area code          |
| bls_area_title       | VARCHAR      | BLS area title/name           |
| area_level           | VARCHAR      | BLS area level classification |
| mapping_method       | VARCHAR      | Mapping method used           |
| mapping_priority     | INTEGER      | Mapping priority ranking      |
| confidence_score     | DECIMAL(3,2) | Confidence score (0.60-0.95)  |
| mapping_notes        | VARCHAR      | Additional mapping notes      |
| created_date         | TIMESTAMP    | Record creation timestamp     |

**Mapping Methods & Distribution**:

- "DIRECT_CBSA_MATCH" - 4,789 hospitals (54.4%, 95% confidence)
- "STATE_FALLBACK" - 3,137 hospitals (35.6%, 60% confidence)
- "CBSA_PATTERN_MATCH" - 547 hospitals (6.2%, 85% confidence)
- "COUNTY_MAPPING" - 209 hospitals (2.4%, 70% confidence)
- "CITY_MSA_MAPPING" - 123 hospitals (1.4%, 75% confidence)

### 5. bls_area_mapping (712 records)

**Purpose**: BLS area reference table with hierarchical area information

| Column Name      | Data Type    | Description                                      |
| ---------------- | ------------ | ------------------------------------------------ |
| bls_area_code    | VARCHAR      | BLS area code                                    |
| bls_area_title   | VARCHAR      | BLS area title                                   |
| area_type        | INTEGER      | Area type classification                         |
| state_code       | VARCHAR      | State code                                       |
| area_level       | VARCHAR      | Area level (National, State, Metropolitan, etc.) |
| confidence_score | DECIMAL(3,2) | Default confidence score for area type           |

---

## Analytical Views

### 1. hospital_derived_metrics (26,366 records)

**Purpose**: Core analytical view with calculated performance metrics
**Key Derived Variables**:

- `contract_per_bed`: Contract labor cost per licensed bed
- `occupancy_rate`: Bed occupancy rate
- `contract_pct_of_payroll`: Contract labor as % of total payroll
- `employer_burden_ratio`: Employer burden ratio calculation
- `bwork_cost_est`: Estimated total burden-adjusted wages
- `estimated_contract_hours`: Estimated contract labor hours
- `estimated_contract_hourly`: Estimated hourly rate for contract labor

### 2. hospital_metrics_enhanced (26,366 records)

**Purpose**: Enhanced metrics with revenue and Medicaid exposure data
**Additional Fields**:

- `medicaid_revenue_pct`: Medicaid revenue as % of total patient revenue
- All revenue fields from cost_reports table

### 3. hospital_segments (13,920 records)

**Purpose**: Strategic hospital segmentation for contract labor targeting
**Segments**:

- "High Contract Reliance (Top Decile)" - 1,392 hospitals (10.0%)
- "High Occupancy & High Contract" - 925 hospitals (6.6%)
- "High Revenue & High Contract (Good Target)" - 257 hospitals (1.8%)
- "High Medicaid & High Contract (Risky but Urgent)" - 506 hospitals (3.6%)
- "Moderate Contract Users" - 9,662 hospitals (69.4%)
- "Low Contract Priority" - 1,178 hospitals (8.5%)

**Key Fields**:

- `segment_classification`: Strategic segment assignment
- `risk_profile`: Risk assessment (High/Medium/Low)
- `market_opportunity_score`: Calculated opportunity score (1-100)
- `contract_decile`: Contract reliance decile ranking

### 4. segment_analytics (6 records)

**Purpose**: Aggregate statistics by hospital segment
**Metrics**:

- Hospital count per segment
- Average contract percentage
- Average occupancy rate
- Average net revenue
- Total segment contract spending
- Market opportunity scores

### 5. segmentation_thresholds (1 record)

**Purpose**: Percentile thresholds used for segmentation
**Thresholds**:

- Contract 90th percentile: 21.8%
- Contract 70th percentile: 10.2%
- Occupancy 70th percentile: 70.9%
- Revenue 70th percentile: $352M
- Medicaid 70th percentile: 3.5%

### 6. hospital_market_intelligence (13,920 records)

**Purpose**: Comprehensive market intelligence combining all metrics

### 7. hospital_financial_performance (13,920 records)

**Purpose**: Financial performance analysis view

### 8. market_intelligence (13,920 records)

**Purpose**: Market intelligence summary view

### 9. nursing_market_analysis (varies)

**Purpose**: Nursing market analysis by geographic area

---

## Key Relationships & Mappings

### Primary Relationships

1. **hospitals** ↔ **cost_reports**: `provider_ccn` (1:many)
2. **hospitals** ↔ **hospital_bls_mapping**: `provider_ccn` (1:many)
3. **hospital_bls_mapping** ↔ **nursing_wages**: `bls_area_code` = `area_code` (many:many)
4. **hospital_bls_mapping** ↔ **bls_area_mapping**: `bls_area_code` (many:1)

### Mapping Coverage Statistics

- **Hospital-BLS Mapping Coverage**: 99.8% (6,109/6,121 unique hospitals)
- **Average Confidence Score**: 0.81 (Good quality)
- **High Confidence Mappings**: 60.6% (Direct CBSA + Pattern Match)
- **Derived Metrics Coverage**: 53-97% across different metrics
- **Segmentation Coverage**: 100% for hospitals with complete data

### Geographic Coverage

- **States Covered**: All 50 US states
- **Metropolitan Areas**: 384 BLS metropolitan statistical areas
- **Rural Areas**: State-level fallback coverage

---

## Data Quality Metrics

### Completeness Rates

- Contract labor data: 97%
- Occupancy rate calculation: 97.4%
- Revenue data: 100%
- Employer burden ratio: 61.8%
- BLS wage mapping: 99.8%

### Data Processing Notes

- Null values imputed with mean values where appropriate
- Duplicate mappings resolved through CTE-based aggregation
- Hierarchical mapping strategy ensures maximum coverage
- Views used instead of table modifications for flexibility

### Update Frequency

- Cost reports: Annual (most recent: 2022)
- Nursing wages: Annual (2021-2024 range)
- BLS area mapping: Static reference data
- Hospital directory: Updated with cost report refreshes

---

## Query Performance Considerations

### Indexed Fields (Implicit in DuckDB)

- `provider_ccn` in all tables
- `bls_area_code` in mapping tables
- `fiscal_year_end_date` for temporal queries

### Recommended Query Patterns

- Use views for complex analytics to leverage pre-calculated metrics
- Filter by `segment_classification` for targeted analysis
- Use `mapping_confidence` for data quality assessment
- Leverage `market_opportunity_score` for prioritization

This database provides a comprehensive foundation for healthcare contract labor market analysis, hospital targeting, and strategic decision-making with high data quality and extensive analytical capabilities.
