-- source: CRM.tq_crm.hte_tqc_sys_process_sub_areas  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_code') AS sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprc_code') AS sprsa_sprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprca_code') AS sprsa_sprca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_default_usr_code') AS sprsa_default_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sht_desc') AS sprsa_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sub_area') AS sprsa_sub_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_type') AS sprsa_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_visible') AS sprsa_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_sys_process_sub_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
