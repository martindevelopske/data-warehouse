-- source: GIB.tq_gis.gin_generic_tab_cols  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtc_sec_sect_code') AS ggtc_sec_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtc_sect_sht_desc') AS ggtc_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtc_sec_scl_code') AS ggtc_sec_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtc_col_id') AS ggtc_col_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtc_col_desc') AS ggtc_col_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtc_level') AS ggtc_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_generic_tab_cols'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
