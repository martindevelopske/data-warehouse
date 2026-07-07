-- source: GIB.tq_gis.gin_pedal_cycle  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_cycle_condition') AS ped_cycle_condition,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_usage') AS ped_usage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_cycle_storage') AS ped_cycle_storage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ped_ipp_code') AS ped_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ped_ipu_code') AS ped_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_make') AS ped_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_frame_no') AS ped_frame_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ped_cycle_type') AS ped_cycle_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ped_manf_yr') AS ped_manf_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ped_purchase_yr') AS ped_purchase_yr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pedal_cycle'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
