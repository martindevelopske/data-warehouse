-- source: GIB.tq_gis.gin_bk_codes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'bk_code')  AS bk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bk_name')  AS bk_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bk_cd')     AS bk_cd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bk_codes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
