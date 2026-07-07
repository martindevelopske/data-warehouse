-- source: GIB.tq_gis.gin_fid_past_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdgp_code') AS fdgp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_wef') AS fdgp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_wet') AS fdgp_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_position_held') AS fdgp_position_held,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_reason_left') AS fdgp_reason_left,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_referee_name') AS fdgp_referee_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_referee_addrs') AS fdgp_referee_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_unemloyment_wef') AS fdgp_unemloyment_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_unemloyment_wet') AS fdgp_unemloyment_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_unrelated_referee') AS fdgp_unrelated_referee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_unrelated_occupation') AS fdgp_unrelated_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fdgp_unrelated_address') AS fdgp_unrelated_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fdgp_fdg_code') AS fdgp_fdg_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fid_past_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
