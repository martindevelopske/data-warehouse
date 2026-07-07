-- source: GIB.tq_gis.gin_driver_during_losses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddl_code')  AS ddl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddl_mcp_code') AS ddl_mcp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_cmb_claim_no') AS ddl_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_name') AS ddl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_drv_type') AS ddl_drv_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_licence_no') AS ddl_licence_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_issue_date') AS ddl_issue_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_expiry_date') AS ddl_expiry_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_endorsment') AS ddl_endorsment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddl_emp_yr') AS ddl_emp_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddl_emp_mon') AS ddl_emp_mon,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_acc_hist') AS ddl_acc_hist,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_police_chg') AS ddl_police_chg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_occupation') AS ddl_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_dob')  AS ddl_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_postal_addrs') AS ddl_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_town') AS ddl_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_country') AS ddl_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_phone') AS ddl_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_employed') AS ddl_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_experience') AS ddl_experience,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_liability') AS ddl_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_remarks') AS ddl_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_drv_own_vehicle') AS ddl_drv_own_vehicle,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_drv_insurer') AS ddl_drv_insurer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_drv_pol_no') AS ddl_drv_pol_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_driver_during_losses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
