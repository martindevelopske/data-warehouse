-- source: GIB.tq_gis.gin_hotel_employees_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hes_code')  AS hes_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hes_ipu_code') AS hes_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hes_item') AS hes_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hes_limit') AS hes_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hes_item_no') AS hes_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hes_qr_code') AS hes_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hes_qsr_code') AS hes_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hotel_employees_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
