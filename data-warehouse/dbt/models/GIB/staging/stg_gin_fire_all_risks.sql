-- source: GIB.tq_gis.gin_fire_all_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_item_no') AS far_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'far_item_desc') AS far_item_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_item_value') AS far_item_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_ipp_code') AS far_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_ipu_code') AS far_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_code')  AS far_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_qr_code') AS far_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'far_qsr_code') AS far_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_all_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
