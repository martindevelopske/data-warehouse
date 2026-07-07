-- source: CRM.tq_crm.tqc_insurers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ins_code')  AS ins_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_sht_desc') AS ins_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_name') AS ins_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_ira_license_no') AS ins_ira_license_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_pin_no') AS ins_pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_reg_no') AS ins_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_email') AS ins_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_phone_no') AS ins_phone_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_physical_addr') AS ins_physical_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_status') AS ins_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_created_by') AS ins_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_created_date') AS ins_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_modified_by') AS ins_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ins_modified_date') AS ins_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_insurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
