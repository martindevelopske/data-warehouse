-- source: CRM.tq_crm.tqc_client_employers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_code') AS clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_code')  AS cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'town_code') AS town_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_zip_code') AS pst_zip_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sector_code') AS sector_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employer_type') AS employer_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employer_name') AS employer_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'payroll_no') AS payroll_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'min_salary') AS min_salary,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'max_salary') AS max_salary,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'monthly_income') AS monthly_income,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employment_date') AS employment_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employer_nos') AS employer_nos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employer_cells') AS employer_cells,
  JSONExtractString(if(op = 'd', before_data, after_data), 'employer_fax') AS employer_fax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'state_code') AS state_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_employers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
