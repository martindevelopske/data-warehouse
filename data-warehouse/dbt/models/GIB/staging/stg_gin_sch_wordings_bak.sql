-- source: GIB.tq_gis.gin_sch_wordings_bak  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sw_code')   AS sw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sw_scl_code') AS sw_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sw_subject') AS sw_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sw_wording') AS sw_wording,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sw_template_name') AS sw_template_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sch_wordings_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
