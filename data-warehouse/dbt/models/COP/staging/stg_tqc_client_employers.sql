-- source: COP.tq_crm.tqc_client_employers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_code')) AS clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_code')) AS cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TOWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'town_code')) AS town_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PST_ZIP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PST_ZIP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_zip_code')) AS pst_zip_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SECTOR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SECTOR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sector_code')) AS sector_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'employer_type')) AS employer_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'employer_name')) AS employer_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PAYROLL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PAYROLL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'payroll_no')) AS payroll_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MIN_SALARY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MIN_SALARY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'min_salary')) AS min_salary,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAX_SALARY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MAX_SALARY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'max_salary')) AS max_salary,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MONTHLY_INCOME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MONTHLY_INCOME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthly_income')) AS monthly_income,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYMENT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYMENT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'employment_date')) AS employment_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYER_NOS'), JSONExtractString(if(op = 'd', before_data, after_data), 'employer_nos')) AS employer_nos,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_CELLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYER_CELLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'employer_cells')) AS employer_cells,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMPLOYER_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'employer_fax')) AS employer_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STATE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'state_code')) AS state_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_employers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
