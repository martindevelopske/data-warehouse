-- source: GIB.tq_gis.gin_hotel_material_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hms_code')  AS hms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hms_ipu_code') AS hms_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hms_item') AS hms_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hms_si')   AS hms_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hms_item_no') AS hms_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hms_qr_code') AS hms_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hms_qsr_code') AS hms_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hotel_material_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
