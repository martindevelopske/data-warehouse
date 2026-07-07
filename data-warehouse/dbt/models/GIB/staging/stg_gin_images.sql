-- source: GIB.tq_gis.gin_images  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'img_code')  AS img_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'img_type') AS img_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'img_date') AS img_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'img_record_date') AS img_record_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'img_pol_policy_no') AS img_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'img_image_path') AS img_image_path,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_images'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
