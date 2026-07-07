-- source: GIB.tq_gis.gin_scheme_2s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_code') AS sch2_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_val_rail_carr') AS sch2_val_rail_carr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_val_rail_own') AS sch2_val_rail_own,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_val_road_carr_veh') AS sch2_val_road_carr_veh,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_val_road_own_veh') AS sch2_val_road_own_veh,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_value_consgn') AS sch2_value_consgn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch2_goods_condition') AS sch2_goods_condition,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_ipp_code') AS sch2_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch2_ipu_code') AS sch2_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_scheme_2s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
