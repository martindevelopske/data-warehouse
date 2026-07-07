-- source: GIB.tq_gis.gin_busin_allrisk_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_code')  AS bas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_ipu_code') AS bas_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bas_item') AS bas_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_si')    AS bas_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_item_no') AS bas_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_qr_code') AS bas_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bas_qsr_code') AS bas_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_allrisk_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
