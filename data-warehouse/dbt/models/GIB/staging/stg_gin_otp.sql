-- source: GIB.tq_gis.gin_otp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expiry_time') AS expiry_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'generation_time') AS generation_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'otp_value') AS otp_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_identifier') AS user_identifier,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'verified')  AS verified,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_otp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
