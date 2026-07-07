-- source: GIB.tq_gis.gin_busin_electronic_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bes_code')  AS bes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bes_ipu_code') AS bes_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bes_item') AS bes_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bes_si')   AS bes_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bes_qr_code') AS bes_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bes_qsr_code') AS bes_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_electronic_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
