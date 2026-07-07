-- source: GIB.tq_gis.tqc_sys_roles_processes18102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_code') AS srprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_srls_code') AS srprc_srls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_sprc_code') AS srprc_sprc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_roles_processes18102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
