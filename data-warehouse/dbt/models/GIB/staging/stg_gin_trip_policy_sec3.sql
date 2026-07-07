-- source: GIB.tq_gis.gin_trip_policy_sec3  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpspl_code') AS gtpspl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpspl_ipu_code') AS gtpspl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtpspl_limit') AS gtpspl_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpspl_qr_code') AS gtpspl_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtpspl_qsr_code') AS gtpspl_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trip_policy_sec3'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
