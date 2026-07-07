-- source: GIB.tq_gis.gin_web_categories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_code') AS wprodc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_img_url') AS wprodc_img_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_sht_desc') AS wprodc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_desc') AS wprodc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_img') AS wprodc_img,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_nav_url') AS wprodc_nav_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_created_dt') AS wprodc_created_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_read_more_url') AS wprodc_read_more_url,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wprodc_order') AS wprodc_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_display_recent') AS wprodc_display_recent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_subsidiaries_applicable') AS wprodc_subsidiaries_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wprodc_portforlio_applicable') AS wprodc_portforlio_applicable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
