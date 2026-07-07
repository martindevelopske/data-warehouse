-- source: GIB.tq_gis.gin_api_tokens  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gat_token') AS gat_token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gat_date_issued') AS gat_date_issued,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gat_expiry_date') AS gat_expiry_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_api_tokens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
