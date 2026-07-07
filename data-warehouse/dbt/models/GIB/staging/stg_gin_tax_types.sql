-- source: GIB.tq_gis.gin_tax_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tax_code')  AS tax_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tax_desc') AS tax_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tax_default') AS tax_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tax_ren_end') AS tax_ren_end,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tax_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
