-- source: CRM.tq_crm.tqc_sys_prcss_subarea_lmts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_code') AS spsat_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_sprsa_code') AS spsat_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_no_of_level') AS spsat_no_of_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_min_limit') AS spsat_min_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_max_limit') AS spsat_max_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_pro_code') AS spsat_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spsat_pro_sht_desc') AS spsat_pro_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_prcss_subarea_lmts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
