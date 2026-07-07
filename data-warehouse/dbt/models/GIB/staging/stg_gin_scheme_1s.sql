-- source: GIB.tq_gis.gin_scheme_1s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch1_veh_reg_no') AS sch1_veh_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch1_veh_make') AS sch1_veh_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch1_type') AS sch1_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_carry_cap') AS sch1_carry_cap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_man_yr') AS sch1_man_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_no_trail') AS sch1_no_trail,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_trail_cap') AS sch1_trail_cap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_veh_limit') AS sch1_veh_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_trail_limit') AS sch1_trail_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch1_registered_letters') AS sch1_registered_letters,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_ipp_code') AS sch1_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch1_ipu_code') AS sch1_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_scheme_1s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
