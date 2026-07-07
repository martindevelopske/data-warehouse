-- source: GIB.tq_gis.gin_web_transport_modes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sht_desc') AS sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'web_show') AS web_show,
  JSONExtractString(if(op = 'd', before_data, after_data), 'applicable_taxes') AS applicable_taxes,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_transport_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
