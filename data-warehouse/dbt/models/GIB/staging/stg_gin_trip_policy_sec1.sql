-- source: GIB.tq_gis.gin_trip_policy_sec1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtps_code') AS gtps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtps_ipu_code') AS gtps_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtps_item') AS gtps_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtps_desc') AS gtps_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtps_liab_limit') AS gtps_liab_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtps_qr_code') AS gtps_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtps_qsr_code') AS gtps_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trip_policy_sec1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
