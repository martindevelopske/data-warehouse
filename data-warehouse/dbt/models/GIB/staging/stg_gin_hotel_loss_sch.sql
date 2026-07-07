-- source: GIB.tq_gis.gin_hotel_loss_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hls_code')  AS hls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hls_ipu_code') AS hls_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hls_item') AS hls_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hls_si')   AS hls_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hls_item_no') AS hls_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hls_qr_code') AS hls_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hls_qsr_code') AS hls_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hotel_loss_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
