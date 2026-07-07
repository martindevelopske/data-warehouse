-- source: GIB.tq_gis.gin_web_cert_pickup_loc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_code')  AS loc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_branch_code') AS loc_branch_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_branch_name') AS loc_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_address') AS loc_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_type') AS loc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_qr_code') AS loc_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loc_name') AS loc_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_cert_pickup_loc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
