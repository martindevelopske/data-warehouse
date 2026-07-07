-- source: GIB.tq_gis.gin_wrd_prn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrd_code')  AS wrd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrd_sect_head') AS wrd_sect_head,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wrd_sect_wording') AS wrd_sect_wording,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrd_det_code') AS wrd_det_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrd_sec_code') AS wrd_sec_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_wrd_prn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
