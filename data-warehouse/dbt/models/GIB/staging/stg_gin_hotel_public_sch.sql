-- source: GIB.tq_gis.gin_hotel_public_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hps_code')  AS hps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hps_ipu_code') AS hps_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hps_item') AS hps_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hps_limit') AS hps_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hps_item_no') AS hps_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hps_qr_code') AS hps_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hps_qsr_code') AS hps_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hotel_public_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
