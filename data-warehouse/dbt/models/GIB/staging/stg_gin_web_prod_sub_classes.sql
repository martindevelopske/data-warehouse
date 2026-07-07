-- source: GIB.tq_gis.gin_web_prod_sub_classes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpscl_code') AS wpscl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpscl_wprodc_id') AS wpscl_wprodc_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpscl_scl_code') AS wpscl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpscl_scl_sht_desc') AS wpscl_scl_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpscl_scl_desc') AS wpscl_scl_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpscl_scl_img_url') AS wpscl_scl_img_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpscl_scl_read_more_url') AS wpscl_scl_read_more_url,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpscl_scl_order') AS wpscl_scl_order,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_prod_sub_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
