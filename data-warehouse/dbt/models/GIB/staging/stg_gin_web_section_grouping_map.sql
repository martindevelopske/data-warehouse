-- source: GIB.tq_gis.gin_web_section_grouping_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsgm_code') AS wsgm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsgm_sect_code') AS wsgm_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsgm_scl_code') AS wsgm_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsgm_wsg_code') AS wsgm_wsg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsgm_order') AS wsgm_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wsgm_fetched_from_aims') AS wsgm_fetched_from_aims,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_section_grouping_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
