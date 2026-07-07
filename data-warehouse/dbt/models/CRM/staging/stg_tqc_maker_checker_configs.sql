-- source: CRM.tq_crm.tqc_maker_checker_configs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_code')  AS mkc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprc_code') AS mkc_sprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprca_code') AS mkc_sprca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprsa_code') AS mkc_sprsa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mkc_status') AS mkc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mkc_applicable_area') AS mkc_applicable_area,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sys_code') AS mkc_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_maker_checker_configs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
