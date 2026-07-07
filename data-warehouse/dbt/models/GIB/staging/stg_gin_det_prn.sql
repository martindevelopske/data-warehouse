-- source: GIB.tq_gis.gin_det_prn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'det_code')  AS det_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'det_sect_no') AS det_sect_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'det_sect_head') AS det_sect_head,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'det_prn_code') AS det_prn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'det_sec_code') AS det_sec_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_det_prn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
