-- source: GIB.tq_gis.hte_gin_subcl_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_code')  AS sec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_new_sect_code') AS sec_new_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_scl_code') AS sec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_sect_code') AS sec_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_sza_code') AS sec_sza_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_version') AS sec_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wef')  AS sec_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wet')  AS sec_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_declaration') AS sec_declaration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_excess_details') AS sec_excess_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_new_sect_sht_desc') AS sec_new_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_sect_sht_desc') AS sec_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_sect_type') AS sec_sect_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_sza_sht_desc') AS sec_sza_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_subcl_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
