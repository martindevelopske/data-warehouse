-- source: GIB.tq_gis.gin_web_section_grouping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsg_code')  AS wsg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wsg_title') AS wsg_title,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsg_sect_code') AS wsg_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wsg_order') AS wsg_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wsg_should_change_premium') AS wsg_should_change_premium,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_section_grouping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
