-- DuckDB Script to Create Healthcare Intelligence Database
-- Author: Healthcare Analytics
-- Date: August 2025

-- Create the database file (optional - DuckDB will create it automatically)
-- .open healthcare_intelligence.db

-- ========================================
-- COST REPORTS TABLE (2020, 2021, 2022)
-- ========================================

CREATE TABLE IF NOT EXISTS cost_reports (
    -- Record identification
    rpt_rec_num INTEGER,
    provider_ccn VARCHAR(10),
    hospital_name VARCHAR(100),
    street_address VARCHAR(100),
    city VARCHAR(50),
    state_code VARCHAR(2),
    zip_code VARCHAR(10),
    county VARCHAR(50),
    medicare_cbsa_number VARCHAR(10),
    rural_versus_urban VARCHAR(1),
    ccn_facility_type VARCHAR(10),
    provider_type INTEGER,
    type_of_control INTEGER,
    
    -- Fiscal year information
    fiscal_year_begin_date DATE,
    fiscal_year_end_date DATE,
    
    -- Staffing information
    fte_employees_on_payroll DECIMAL(10,2),
    number_of_interns_and_residents_fte DECIMAL(10,2),
    
    -- Patient days by title
    total_days_title_v INTEGER,
    total_days_title_xviii INTEGER,
    total_days_title_xix INTEGER,
    total_days_all_titles INTEGER,
    
    -- Bed information
    number_of_beds INTEGER,
    total_bed_days_available INTEGER,
    
    -- Discharges by title
    total_discharges_title_v INTEGER,
    total_discharges_title_xviii INTEGER,
    total_discharges_title_xix INTEGER,
    total_discharges_all_titles INTEGER,
    
    -- Sub-provider totals
    number_of_beds_all_subproviders INTEGER,
    
    -- Hospital-specific metrics for adults & pediatrics
    hospital_total_days_title_v_adults_peds INTEGER,
    hospital_total_days_title_xviii_adults_peds INTEGER,
    hospital_total_days_title_xix_adults_peds INTEGER,
    hospital_total_days_all_titles_adults_peds INTEGER,
    hospital_number_of_beds_adults_peds INTEGER,
    hospital_total_bed_days_available_adults_peds INTEGER,
    hospital_total_discharges_title_v_adults_peds INTEGER,
    hospital_total_discharges_title_xviii_adults_peds INTEGER,
    hospital_total_discharges_title_xix_adults_peds INTEGER,
    hospital_total_discharges_all_titles_adults_peds INTEGER,
    
    -- Financial metrics - Care costs
    cost_of_charity_care DECIMAL(15,2),
    total_bad_debt_expense DECIMAL(15,2),
    cost_of_uncompensated_care DECIMAL(15,2),
    total_unreimbursed_and_uncompensated_care DECIMAL(15,2),
    
    -- Financial metrics - Operating costs
    total_salaries_from_worksheet_a DECIMAL(15,2),
    overhead_non_salary_costs DECIMAL(15,2),
    depreciation_cost DECIMAL(15,2),
    total_costs DECIMAL(15,2),
    
    -- Revenue metrics
    inpatient_total_charges DECIMAL(15,2),
    outpatient_total_charges DECIMAL(15,2),
    combined_outpatient_inpatient_total_charges DECIMAL(15,2),
    
    -- Wage-related costs
    wage_related_costs_core DECIMAL(15,2),
    wage_related_costs_rhc_fqhc DECIMAL(15,2),
    total_salaries_adjusted DECIMAL(15,2),
    contract_labor_direct_patient_care DECIMAL(15,2),
    wage_related_costs_part_a_teaching_physicians DECIMAL(15,2),
    wage_related_costs_interns_and_residents DECIMAL(15,2),
    
    -- Assets - Current
    cash_on_hand_and_in_banks DECIMAL(15,2),
    temporary_investments DECIMAL(15,2),
    notes_receivable DECIMAL(15,2),
    accounts_receivable DECIMAL(15,2),
    less_allowances_for_uncollectible_notes_and_accounts_receivable DECIMAL(15,2),
    inventory DECIMAL(15,2),
    prepaid_expenses DECIMAL(15,2),
    other_current_assets DECIMAL(15,2),
    total_current_assets DECIMAL(15,2),
    
    -- Assets - Fixed
    land DECIMAL(15,2),
    land_improvements DECIMAL(15,2),
    buildings DECIMAL(15,2),
    leasehold_improvements DECIMAL(15,2),
    fixed_equipment DECIMAL(15,2),
    major_movable_equipment DECIMAL(15,2),
    minor_equipment_depreciable DECIMAL(15,2),
    health_information_technology_designated_assets DECIMAL(15,2),
    total_fixed_assets DECIMAL(15,2),
    
    -- Assets - Other
    investments DECIMAL(15,2),
    other_assets DECIMAL(15,2),
    total_other_assets DECIMAL(15,2),
    total_assets DECIMAL(15,2),
    
    -- Liabilities - Current
    accounts_payable DECIMAL(15,2),
    salaries_wages_and_fees_payable DECIMAL(15,2),
    payroll_taxes_payable DECIMAL(15,2),
    notes_and_loans_payable_short_term DECIMAL(15,2),
    deferred_income DECIMAL(15,2),
    other_current_liabilities DECIMAL(15,2),
    total_current_liabilities DECIMAL(15,2),
    
    -- Liabilities - Long term
    mortgage_payable DECIMAL(15,2),
    notes_payable DECIMAL(15,2),
    unsecured_loans DECIMAL(15,2),
    other_long_term_liabilities DECIMAL(15,2),
    total_long_term_liabilities DECIMAL(15,2),
    total_liabilities DECIMAL(15,2),
    
    -- Fund balances
    general_fund_balance DECIMAL(15,2),
    total_fund_balances DECIMAL(15,2),
    total_liabilities_and_fund_balances DECIMAL(15,2),
    
    -- DRG and payment information
    drg_amounts_other_than_outlier_payments DECIMAL(15,2),
    drg_amounts_before_october_1 DECIMAL(15,2),
    drg_amounts_after_october_1 DECIMAL(15,2),
    outlier_payments_for_discharges DECIMAL(15,2),
    disproportionate_share_adjustment DECIMAL(15,2),
    allowable_dsh_percentage DECIMAL(8,4),
    managed_care_simulated_payments DECIMAL(15,2),
    total_ime_payment DECIMAL(15,2),
    
    -- Revenue and income
    inpatient_revenue DECIMAL(15,2),
    outpatient_revenue DECIMAL(15,2),
    total_patient_revenue DECIMAL(15,2),
    less_contractual_allowance_and_discounts_on_patients_accounts DECIMAL(15,2),
    net_patient_revenue DECIMAL(15,2),
    less_total_operating_expense DECIMAL(15,2),
    net_income_from_service_to_patients DECIMAL(15,2),
    total_other_income DECIMAL(15,2),
    total_income DECIMAL(15,2),
    total_other_expenses DECIMAL(15,2),
    net_income DECIMAL(15,2),
    
    -- Ratios and metrics
    cost_to_charge_ratio DECIMAL(15,6),
    net_revenue_from_medicaid DECIMAL(15,2),
    medicaid_charges DECIMAL(15,2),
    net_revenue_from_stand_alone_chip DECIMAL(15,2),
    stand_alone_chip_charges DECIMAL(15,2)
);

-- Create index on key fields for better query performance
CREATE INDEX IF NOT EXISTS idx_cost_reports_provider_ccn ON cost_reports(provider_ccn);
CREATE INDEX IF NOT EXISTS idx_cost_reports_state ON cost_reports(state_code);
CREATE INDEX IF NOT EXISTS idx_cost_reports_fiscal_year ON cost_reports(fiscal_year_end_date);
CREATE INDEX IF NOT EXISTS idx_cost_reports_hospital_name ON cost_reports(hospital_name);

-- ========================================
-- NURSING WAGES TABLE (2021-2024)
-- ========================================

CREATE TABLE IF NOT EXISTS nursing_wages (
    -- Occupation classification
    soc_code VARCHAR(10),
    occupation_title VARCHAR(100),
    
    -- Geographic information
    area_code VARCHAR(10),
    area_title VARCHAR(100),
    area_type INTEGER,
    
    -- Employment statistics
    total_employment DECIMAL(12,1),
    employment_rse_percent DECIMAL(5,1),
    jobs_per_1000 DECIMAL(8,2),
    location_quotient DECIMAL(8,2),
    
    -- Wage statistics - Hourly
    mean_hourly_wage DECIMAL(8,2),
    median_hourly_wage DECIMAL(8,2),
    percentile_10th_hourly_wage DECIMAL(8,2),
    percentile_25th_hourly_wage DECIMAL(8,2),
    percentile_75th_hourly_wage DECIMAL(8,2),
    percentile_90th_hourly_wage DECIMAL(8,2),
    
    -- Wage statistics - Annual
    mean_annual_wage DECIMAL(12,1),
    median_annual_wage DECIMAL(12,1),
    percentile_10th_annual_wage DECIMAL(12,1),
    percentile_25th_annual_wage DECIMAL(12,1),
    percentile_75th_annual_wage DECIMAL(12,1),
    percentile_90th_annual_wage DECIMAL(12,1),
    
    -- Time dimension
    year INTEGER
);

-- Create indexes for nursing wages table
CREATE INDEX IF NOT EXISTS idx_nursing_wages_soc_code ON nursing_wages(soc_code);
CREATE INDEX IF NOT EXISTS idx_nursing_wages_area_code ON nursing_wages(area_code);
CREATE INDEX IF NOT EXISTS idx_nursing_wages_year ON nursing_wages(year);
CREATE INDEX IF NOT EXISTS idx_nursing_wages_occupation ON nursing_wages(occupation_title);

-- ========================================
-- DATA LOADING COMMANDS
-- ========================================

-- Load Cost Reports data for 2020
INSERT INTO cost_reports 
SELECT 
    rpt_rec_num,
    "Provider CCN",
    "Hospital Name",
    "Street Address",
    City,
    "State Code",
    "Zip Code",
    County,
    "Medicare CBSA Number",
    "Rural Versus Urban",
    "CCN Facility Type",
    "Provider Type",
    "Type of Control",
    CAST("Fiscal Year Begin Date" AS DATE),
    CAST("Fiscal Year End Date" AS DATE),
    CAST("FTE - Employees on Payroll" AS DECIMAL(10,2)),
    CAST("Number of Interns and Residents (FTE)" AS DECIMAL(10,2)),
    CAST("Total Days Title V" AS INTEGER),
    CAST("Total Days Title XVIII" AS INTEGER),
    CAST("Total Days Title XIX" AS INTEGER),
    CAST("Total Days (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds" AS INTEGER),
    CAST("Total Bed Days Available" AS INTEGER),
    CAST("Total Discharges Title V" AS INTEGER),
    CAST("Total Discharges Title XVIII" AS INTEGER),
    CAST("Total Discharges Title XIX" AS INTEGER),
    CAST("Total Discharges (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds + Total for all Subproviders" AS INTEGER),
    CAST("Hospital Total Days Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Hospital Number of Beds For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Bed Days Available For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Cost of Charity Care" AS DECIMAL(15,2)),
    CAST("Total Bad Debt Expense" AS DECIMAL(15,2)),
    CAST("Cost of Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Unreimbursed and Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Salaries From Worksheet A" AS DECIMAL(15,2)),
    CAST("Overhead Non-Salary Costs" AS DECIMAL(15,2)),
    CAST("Depreciation Cost" AS DECIMAL(15,2)),
    CAST("Total Costs" AS DECIMAL(15,2)),
    CAST("Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Outpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Combined Outpatient + Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (Core)" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (RHC/FQHC)" AS DECIMAL(15,2)),
    CAST("Total Salaries (adjusted)" AS DECIMAL(15,2)),
    CAST("Contract Labor: Direct Patient Care" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Part - A Teaching Physicians" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Interns and Residents" AS DECIMAL(15,2)),
    CAST("Cash on Hand and in Banks" AS DECIMAL(15,2)),
    CAST("Temporary Investments" AS DECIMAL(15,2)),
    CAST("Notes Receivable" AS DECIMAL(15,2)),
    CAST("Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Less: Allowances for Uncollectible Notes and Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Inventory" AS DECIMAL(15,2)),
    CAST("Prepaid Expenses" AS DECIMAL(15,2)),
    CAST("Other Current Assets" AS DECIMAL(15,2)),
    CAST("Total Current Assets" AS DECIMAL(15,2)),
    CAST("Land" AS DECIMAL(15,2)),
    CAST("Land Improvements" AS DECIMAL(15,2)),
    CAST("Buildings" AS DECIMAL(15,2)),
    CAST("Leasehold Improvements" AS DECIMAL(15,2)),
    CAST("Fixed Equipment" AS DECIMAL(15,2)),
    CAST("Major Movable Equipment" AS DECIMAL(15,2)),
    CAST("Minor Equipment Depreciable" AS DECIMAL(15,2)),
    CAST("Health Information Technology Designated Assets" AS DECIMAL(15,2)),
    CAST("Total Fixed Assets" AS DECIMAL(15,2)),
    CAST("Investments" AS DECIMAL(15,2)),
    CAST("Other Assets" AS DECIMAL(15,2)),
    CAST("Total Other Assets" AS DECIMAL(15,2)),
    CAST("Total Assets" AS DECIMAL(15,2)),
    CAST("Accounts Payable" AS DECIMAL(15,2)),
    CAST("Salaries, Wages, and Fees Payable" AS DECIMAL(15,2)),
    CAST("Payroll Taxes Payable" AS DECIMAL(15,2)),
    CAST("Notes and Loans Payable (Short Term)" AS DECIMAL(15,2)),
    CAST("Deferred Income" AS DECIMAL(15,2)),
    CAST("Other Current Liabilities" AS DECIMAL(15,2)),
    CAST("Total Current Liabilities" AS DECIMAL(15,2)),
    CAST("Mortgage Payable" AS DECIMAL(15,2)),
    CAST("Notes Payable" AS DECIMAL(15,2)),
    CAST("Unsecured Loans" AS DECIMAL(15,2)),
    CAST("Other Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Liabilities" AS DECIMAL(15,2)),
    CAST("General Fund Balance" AS DECIMAL(15,2)),
    CAST("Total Fund Balances" AS DECIMAL(15,2)),
    CAST("Total Liabilities and Fund Balances" AS DECIMAL(15,2)),
    CAST("DRG Amounts Other Than Outlier Payments" AS DECIMAL(15,2)),
    CAST("DRG Amounts Before October 1" AS DECIMAL(15,2)),
    CAST("DRG Amounts After October 1" AS DECIMAL(15,2)),
    CAST("Outlier Payments For Discharges" AS DECIMAL(15,2)),
    CAST("Disproportionate Share Adjustment" AS DECIMAL(15,2)),
    CAST("Allowable DSH Percentage" AS DECIMAL(8,4)),
    CAST("Managed Care Simulated Payments" AS DECIMAL(15,2)),
    CAST("Total IME Payment" AS DECIMAL(15,2)),
    CAST("Inpatient Revenue" AS DECIMAL(15,2)),
    CAST("Outpatient Revenue" AS DECIMAL(15,2)),
    CAST("Total Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Contractual Allowance and Discounts on Patients' Accounts" AS DECIMAL(15,2)),
    CAST("Net Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Total Operating Expense" AS DECIMAL(15,2)),
    CAST("Net Income from Service to Patients" AS DECIMAL(15,2)),
    CAST("Total Other Income" AS DECIMAL(15,2)),
    CAST("Total Income" AS DECIMAL(15,2)),
    CAST("Total Other Expenses" AS DECIMAL(15,2)),
    CAST("Net Income" AS DECIMAL(15,2)),
    CAST("Cost To Charge Ratio" AS DECIMAL(15,6)),
    CAST("Net Revenue from Medicaid" AS DECIMAL(15,2)),
    CAST("Medicaid Charges" AS DECIMAL(15,2)),
    CAST("Net Revenue from Stand-Alone CHIP" AS DECIMAL(15,2)),
    CAST("Stand-Alone CHIP Charges" AS DECIMAL(15,2))
FROM read_csv_auto('/Users/hriteekroy1869/Desktop/zip/CostReport_2020_Final.csv');

-- Load Cost Reports data for 2021
INSERT INTO cost_reports 
SELECT 
    rpt_rec_num,
    "Provider CCN",
    "Hospital Name",
    "Street Address",
    City,
    "State Code",
    "Zip Code",
    County,
    "Medicare CBSA Number",
    "Rural Versus Urban",
    "CCN Facility Type",
    "Provider Type",
    "Type of Control",
    CAST("Fiscal Year Begin Date" AS DATE),
    CAST("Fiscal Year End Date" AS DATE),
    CAST("FTE - Employees on Payroll" AS DECIMAL(10,2)),
    CAST("Number of Interns and Residents (FTE)" AS DECIMAL(10,2)),
    CAST("Total Days Title V" AS INTEGER),
    CAST("Total Days Title XVIII" AS INTEGER),
    CAST("Total Days Title XIX" AS INTEGER),
    CAST("Total Days (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds" AS INTEGER),
    CAST("Total Bed Days Available" AS INTEGER),
    CAST("Total Discharges Title V" AS INTEGER),
    CAST("Total Discharges Title XVIII" AS INTEGER),
    CAST("Total Discharges Title XIX" AS INTEGER),
    CAST("Total Discharges (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds + Total for all Subproviders" AS INTEGER),
    CAST("Hospital Total Days Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Hospital Number of Beds For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Bed Days Available For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Cost of Charity Care" AS DECIMAL(15,2)),
    CAST("Total Bad Debt Expense" AS DECIMAL(15,2)),
    CAST("Cost of Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Unreimbursed and Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Salaries From Worksheet A" AS DECIMAL(15,2)),
    CAST("Overhead Non-Salary Costs" AS DECIMAL(15,2)),
    CAST("Depreciation Cost" AS DECIMAL(15,2)),
    CAST("Total Costs" AS DECIMAL(15,2)),
    CAST("Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Outpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Combined Outpatient + Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (Core)" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (RHC/FQHC)" AS DECIMAL(15,2)),
    CAST("Total Salaries (adjusted)" AS DECIMAL(15,2)),
    CAST("Contract Labor: Direct Patient Care" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Part - A Teaching Physicians" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Interns and Residents" AS DECIMAL(15,2)),
    CAST("Cash on Hand and in Banks" AS DECIMAL(15,2)),
    CAST("Temporary Investments" AS DECIMAL(15,2)),
    CAST("Notes Receivable" AS DECIMAL(15,2)),
    CAST("Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Less: Allowances for Uncollectible Notes and Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Inventory" AS DECIMAL(15,2)),
    CAST("Prepaid Expenses" AS DECIMAL(15,2)),
    CAST("Other Current Assets" AS DECIMAL(15,2)),
    CAST("Total Current Assets" AS DECIMAL(15,2)),
    CAST("Land" AS DECIMAL(15,2)),
    CAST("Land Improvements" AS DECIMAL(15,2)),
    CAST("Buildings" AS DECIMAL(15,2)),
    CAST("Leasehold Improvements" AS DECIMAL(15,2)),
    CAST("Fixed Equipment" AS DECIMAL(15,2)),
    CAST("Major Movable Equipment" AS DECIMAL(15,2)),
    CAST("Minor Equipment Depreciable" AS DECIMAL(15,2)),
    CAST("Health Information Technology Designated Assets" AS DECIMAL(15,2)),
    CAST("Total Fixed Assets" AS DECIMAL(15,2)),
    CAST("Investments" AS DECIMAL(15,2)),
    CAST("Other Assets" AS DECIMAL(15,2)),
    CAST("Total Other Assets" AS DECIMAL(15,2)),
    CAST("Total Assets" AS DECIMAL(15,2)),
    CAST("Accounts Payable" AS DECIMAL(15,2)),
    CAST("Salaries, Wages, and Fees Payable" AS DECIMAL(15,2)),
    CAST("Payroll Taxes Payable" AS DECIMAL(15,2)),
    CAST("Notes and Loans Payable (Short Term)" AS DECIMAL(15,2)),
    CAST("Deferred Income" AS DECIMAL(15,2)),
    CAST("Other Current Liabilities" AS DECIMAL(15,2)),
    CAST("Total Current Liabilities" AS DECIMAL(15,2)),
    CAST("Mortgage Payable" AS DECIMAL(15,2)),
    CAST("Notes Payable" AS DECIMAL(15,2)),
    CAST("Unsecured Loans" AS DECIMAL(15,2)),
    CAST("Other Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Liabilities" AS DECIMAL(15,2)),
    CAST("General Fund Balance" AS DECIMAL(15,2)),
    CAST("Total Fund Balances" AS DECIMAL(15,2)),
    CAST("Total Liabilities and Fund Balances" AS DECIMAL(15,2)),
    CAST("DRG Amounts Other Than Outlier Payments" AS DECIMAL(15,2)),
    CAST("DRG Amounts Before October 1" AS DECIMAL(15,2)),
    CAST("DRG Amounts After October 1" AS DECIMAL(15,2)),
    CAST("Outlier Payments For Discharges" AS DECIMAL(15,2)),
    CAST("Disproportionate Share Adjustment" AS DECIMAL(15,2)),
    CAST("Allowable DSH Percentage" AS DECIMAL(8,4)),
    CAST("Managed Care Simulated Payments" AS DECIMAL(15,2)),
    CAST("Total IME Payment" AS DECIMAL(15,2)),
    CAST("Inpatient Revenue" AS DECIMAL(15,2)),
    CAST("Outpatient Revenue" AS DECIMAL(15,2)),
    CAST("Total Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Contractual Allowance and Discounts on Patients' Accounts" AS DECIMAL(15,2)),
    CAST("Net Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Total Operating Expense" AS DECIMAL(15,2)),
    CAST("Net Income from Service to Patients" AS DECIMAL(15,2)),
    CAST("Total Other Income" AS DECIMAL(15,2)),
    CAST("Total Income" AS DECIMAL(15,2)),
    CAST("Total Other Expenses" AS DECIMAL(15,2)),
    CAST("Net Income" AS DECIMAL(15,2)),
    CAST("Cost To Charge Ratio" AS DECIMAL(15,6)),
    CAST("Net Revenue from Medicaid" AS DECIMAL(15,2)),
    CAST("Medicaid Charges" AS DECIMAL(15,2)),
    CAST("Net Revenue from Stand-Alone CHIP" AS DECIMAL(15,2)),
    CAST("Stand-Alone CHIP Charges" AS DECIMAL(15,2))
FROM read_csv_auto('/Users/hriteekroy1869/Desktop/zip/CostReport_2021_Final.csv');

-- Load Cost Reports data for 2022
INSERT INTO cost_reports 
SELECT 
    rpt_rec_num,
    "Provider CCN",
    "Hospital Name",
    "Street Address",
    City,
    "State Code",
    "Zip Code",
    County,
    "Medicare CBSA Number",
    "Rural Versus Urban",
    "CCN Facility Type",
    "Provider Type",
    "Type of Control",
    CAST("Fiscal Year Begin Date" AS DATE),
    CAST("Fiscal Year End Date" AS DATE),
    CAST("FTE - Employees on Payroll" AS DECIMAL(10,2)),
    CAST("Number of Interns and Residents (FTE)" AS DECIMAL(10,2)),
    CAST("Total Days Title V" AS INTEGER),
    CAST("Total Days Title XVIII" AS INTEGER),
    CAST("Total Days Title XIX" AS INTEGER),
    CAST("Total Days (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds" AS INTEGER),
    CAST("Total Bed Days Available" AS INTEGER),
    CAST("Total Discharges Title V" AS INTEGER),
    CAST("Total Discharges Title XVIII" AS INTEGER),
    CAST("Total Discharges Title XIX" AS INTEGER),
    CAST("Total Discharges (V + XVIII + XIX + Unknown)" AS INTEGER),
    CAST("Number of Beds + Total for all Subproviders" AS INTEGER),
    CAST("Hospital Total Days Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Days (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Hospital Number of Beds For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Bed Days Available For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title V For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XVIII For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges Title XIX For Adults & Peds" AS INTEGER),
    CAST("Hospital Total Discharges (V + XVIII + XIX + Unknown) For Adults & Peds" AS INTEGER),
    CAST("Cost of Charity Care" AS DECIMAL(15,2)),
    CAST("Total Bad Debt Expense" AS DECIMAL(15,2)),
    CAST("Cost of Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Unreimbursed and Uncompensated Care" AS DECIMAL(15,2)),
    CAST("Total Salaries From Worksheet A" AS DECIMAL(15,2)),
    CAST("Overhead Non-Salary Costs" AS DECIMAL(15,2)),
    CAST("Depreciation Cost" AS DECIMAL(15,2)),
    CAST("Total Costs" AS DECIMAL(15,2)),
    CAST("Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Outpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Combined Outpatient + Inpatient Total Charges" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (Core)" AS DECIMAL(15,2)),
    CAST("Wage-Related Costs (RHC/FQHC)" AS DECIMAL(15,2)),
    CAST("Total Salaries (adjusted)" AS DECIMAL(15,2)),
    CAST("Contract Labor: Direct Patient Care" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Part - A Teaching Physicians" AS DECIMAL(15,2)),
    CAST("Wage Related Costs for Interns and Residents" AS DECIMAL(15,2)),
    CAST("Cash on Hand and in Banks" AS DECIMAL(15,2)),
    CAST("Temporary Investments" AS DECIMAL(15,2)),
    CAST("Notes Receivable" AS DECIMAL(15,2)),
    CAST("Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Less: Allowances for Uncollectible Notes and Accounts Receivable" AS DECIMAL(15,2)),
    CAST("Inventory" AS DECIMAL(15,2)),
    CAST("Prepaid Expenses" AS DECIMAL(15,2)),
    CAST("Other Current Assets" AS DECIMAL(15,2)),
    CAST("Total Current Assets" AS DECIMAL(15,2)),
    CAST("Land" AS DECIMAL(15,2)),
    CAST("Land Improvements" AS DECIMAL(15,2)),
    CAST("Buildings" AS DECIMAL(15,2)),
    CAST("Leasehold Improvements" AS DECIMAL(15,2)),
    CAST("Fixed Equipment" AS DECIMAL(15,2)),
    CAST("Major Movable Equipment" AS DECIMAL(15,2)),
    CAST("Minor Equipment Depreciable" AS DECIMAL(15,2)),
    CAST("Health Information Technology Designated Assets" AS DECIMAL(15,2)),
    CAST("Total Fixed Assets" AS DECIMAL(15,2)),
    CAST("Investments" AS DECIMAL(15,2)),
    CAST("Other Assets" AS DECIMAL(15,2)),
    CAST("Total Other Assets" AS DECIMAL(15,2)),
    CAST("Total Assets" AS DECIMAL(15,2)),
    CAST("Accounts Payable" AS DECIMAL(15,2)),
    CAST("Salaries, Wages, and Fees Payable" AS DECIMAL(15,2)),
    CAST("Payroll Taxes Payable" AS DECIMAL(15,2)),
    CAST("Notes and Loans Payable (Short Term)" AS DECIMAL(15,2)),
    CAST("Deferred Income" AS DECIMAL(15,2)),
    CAST("Other Current Liabilities" AS DECIMAL(15,2)),
    CAST("Total Current Liabilities" AS DECIMAL(15,2)),
    CAST("Mortgage Payable" AS DECIMAL(15,2)),
    CAST("Notes Payable" AS DECIMAL(15,2)),
    CAST("Unsecured Loans" AS DECIMAL(15,2)),
    CAST("Other Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Long Term Liabilities" AS DECIMAL(15,2)),
    CAST("Total Liabilities" AS DECIMAL(15,2)),
    CAST("General Fund Balance" AS DECIMAL(15,2)),
    CAST("Total Fund Balances" AS DECIMAL(15,2)),
    CAST("Total Liabilities and Fund Balances" AS DECIMAL(15,2)),
    CAST("DRG Amounts Other Than Outlier Payments" AS DECIMAL(15,2)),
    CAST("DRG Amounts Before October 1" AS DECIMAL(15,2)),
    CAST("DRG Amounts After October 1" AS DECIMAL(15,2)),
    CAST("Outlier Payments For Discharges" AS DECIMAL(15,2)),
    CAST("Disproportionate Share Adjustment" AS DECIMAL(15,2)),
    CAST("Allowable DSH Percentage" AS DECIMAL(8,4)),
    CAST("Managed Care Simulated Payments" AS DECIMAL(15,2)),
    CAST("Total IME Payment" AS DECIMAL(15,2)),
    CAST("Inpatient Revenue" AS DECIMAL(15,2)),
    CAST("Outpatient Revenue" AS DECIMAL(15,2)),
    CAST("Total Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Contractual Allowance and Discounts on Patients' Accounts" AS DECIMAL(15,2)),
    CAST("Net Patient Revenue" AS DECIMAL(15,2)),
    CAST("Less Total Operating Expense" AS DECIMAL(15,2)),
    CAST("Net Income from Service to Patients" AS DECIMAL(15,2)),
    CAST("Total Other Income" AS DECIMAL(15,2)),
    CAST("Total Income" AS DECIMAL(15,2)),
    CAST("Total Other Expenses" AS DECIMAL(15,2)),
    CAST("Net Income" AS DECIMAL(15,2)),
    CAST("Cost To Charge Ratio" AS DECIMAL(15,6)),
    CAST("Net Revenue from Medicaid" AS DECIMAL(15,2)),
    CAST("Medicaid Charges" AS DECIMAL(15,2)),
    CAST("Net Revenue from Stand-Alone CHIP" AS DECIMAL(15,2)),
    CAST("Stand-Alone CHIP Charges" AS DECIMAL(15,2))
FROM read_csv_auto('/Users/hriteekroy1869/Desktop/zip/CostReport_2022_Final.csv');

-- Load Nursing Wages data
INSERT INTO nursing_wages 
SELECT 
    "SOC Code",
    "Occupation Title",
    "Area Code",
    "Area Title",
    CAST("Area Type" AS INTEGER),
    CAST("Total Employment" AS DECIMAL(12,1)),
    CAST("Employment RSE (%)" AS DECIMAL(5,1)),
    CAST("Jobs per 1000" AS DECIMAL(8,2)),
    CAST("Location Quotient" AS DECIMAL(8,2)),
    CAST("Mean Hourly Wage" AS DECIMAL(8,2)),
    CAST("Mean Annual Wage" AS DECIMAL(12,1)),
    CAST("Median Hourly Wage" AS DECIMAL(8,2)),
    CAST("Median Annual Wage" AS DECIMAL(12,1)),
    CAST("10th %ile Hourly Wage" AS DECIMAL(8,2)),
    CAST("25th %ile Hourly Wage" AS DECIMAL(8,2)),
    CAST("75th %ile Hourly Wage" AS DECIMAL(8,2)),
    CAST("90th %ile Hourly Wage" AS DECIMAL(8,2)),
    CAST("10th %ile Annual Wage" AS DECIMAL(12,1)),
    CAST("25th %ile Annual Wage" AS DECIMAL(12,1)),
    CAST("75th %ile Annual Wage" AS DECIMAL(12,1)),
    CAST("90th %ile Annual Wage" AS DECIMAL(12,1)),
    CAST("Year" AS INTEGER)
FROM read_csv_auto('/Users/hriteekroy1869/Desktop/zip/nursing_wages_2021_2024_full.csv');

-- ========================================
-- VALIDATION QUERIES
-- ========================================

-- Check data loading
SELECT 'Cost Reports' as table_name, COUNT(*) as record_count FROM cost_reports
UNION ALL
SELECT 'Nursing Wages' as table_name, COUNT(*) as record_count FROM nursing_wages;

-- Check cost reports by fiscal year
SELECT 
    EXTRACT(YEAR FROM fiscal_year_end_date) as fiscal_year,
    COUNT(*) as hospital_count,
    COUNT(DISTINCT state_code) as states_covered
FROM cost_reports 
WHERE fiscal_year_end_date IS NOT NULL
GROUP BY EXTRACT(YEAR FROM fiscal_year_end_date)
ORDER BY fiscal_year;

-- Check nursing wages by year
SELECT 
    year,
    COUNT(*) as record_count,
    COUNT(DISTINCT soc_code) as occupation_types,
    COUNT(DISTINCT area_code) as geographic_areas
FROM nursing_wages 
GROUP BY year 
ORDER BY year;

-- Sample cost report data
SELECT 
    hospital_name,
    city,
    state_code,
    fiscal_year_end_date,
    total_costs,
    net_patient_revenue,
    fte_employees_on_payroll
FROM cost_reports 
LIMIT 10;

-- Sample nursing wages data
SELECT 
    occupation_title,
    area_title,
    year,
    mean_annual_wage,
    total_employment
FROM nursing_wages 
WHERE occupation_title LIKE '%Nurse%'
LIMIT 10;

-- ========================================
-- USEFUL ANALYTICAL VIEWS
-- ========================================

-- Create a view for hospital financial performance
CREATE VIEW IF NOT EXISTS hospital_financial_performance AS
SELECT 
    provider_ccn,
    hospital_name,
    city,
    state_code,
    fiscal_year_end_date,
    total_costs,
    net_patient_revenue,
    net_income,
    CASE 
        WHEN net_patient_revenue > 0 THEN (net_income / net_patient_revenue) * 100 
        ELSE NULL 
    END AS profit_margin_percent,
    fte_employees_on_payroll,
    number_of_beds,
    total_discharges_all_titles,
    CASE 
        WHEN total_discharges_all_titles > 0 THEN total_costs / total_discharges_all_titles 
        ELSE NULL 
    END AS cost_per_discharge,
    rural_versus_urban
FROM cost_reports
WHERE fiscal_year_end_date IS NOT NULL;

-- Create a view for nursing market analysis
CREATE VIEW IF NOT EXISTS nursing_market_analysis AS
SELECT 
    soc_code,
    occupation_title,
    area_code,
    area_title,
    year,
    total_employment,
    mean_annual_wage,
    median_annual_wage,
    (mean_annual_wage - median_annual_wage) AS wage_skew,
    percentile_90th_annual_wage - percentile_10th_annual_wage AS wage_range,
    location_quotient
FROM nursing_wages;

-- Display completion message
SELECT 'Database creation and data loading completed successfully!' AS status;
