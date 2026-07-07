-- source: GIB.tq_gis.gin_web_third_party_tokens  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwd_code')  AS gwd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwtpt_provider') AS gwtpt_provider,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwtpt_expires_in') AS gwtpt_expires_in,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwtpt_token_value') AS gwtpt_token_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_third_party_tokens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
