-- source: GIB.tq_gis.gin_postal_codes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pc_code')  AS pc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pc_name')  AS pc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pc_town')  AS pc_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pc_fetched_from_aims') AS pc_fetched_from_aims,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_postal_codes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
