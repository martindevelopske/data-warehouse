-- source: GIB.tq_gis.web_section_country_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wscg_gs_code') AS wscg_gs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wscg_coug_code') AS wscg_coug_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'web_section_country_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
