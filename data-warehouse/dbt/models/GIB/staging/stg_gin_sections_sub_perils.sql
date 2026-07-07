-- source: GIB.tq_gis.gin_sections_sub_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_code')  AS ssp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_sht_desc') AS ssp_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssp_desc') AS ssp_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssp_sect_code') AS ssp_sect_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sections_sub_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
