-- source: GIB.tq_gis.gin_goods_transit_ext_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtes_code') AS ggtes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtes_ipu_code') AS ggtes_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtes_decription') AS ggtes_decription,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtes_si')  AS ggtes_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtes_qr_code') AS ggtes_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_goods_transit_ext_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
