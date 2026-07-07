-- source: CRM.tq_crm.tqc_sys_process_areas_tmp  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_code') AS sprca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_sprc_code') AS sprca_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_area') AS sprca_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_sht_desc') AS sprca_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_visible') AS sprca_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_process_areas_tmp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
