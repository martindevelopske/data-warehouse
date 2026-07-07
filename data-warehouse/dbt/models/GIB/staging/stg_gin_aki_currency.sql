-- source: GIB.tq_gis.gin_aki_currency  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acur_id')   AS acur_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acur_symbol') AS acur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acur_cur_symbol') AS acur_cur_symbol,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aki_currency'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
