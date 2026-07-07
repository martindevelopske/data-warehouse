-- source: GIB.tq_gis.tqc_sys_roles_prcs_area18102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_code') AS srpra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_srprc_code') AS srpra_srprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_sprca_code') AS srpra_sprca_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_roles_prcs_area18102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
