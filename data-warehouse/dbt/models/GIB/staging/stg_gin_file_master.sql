-- source: GIB.tq_gis.gin_file_master  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_file_no') AS film_file_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_file_desc') AS film_file_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_type') AS film_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_open_dt') AS film_open_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_location') AS film_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_location_dept') AS film_location_dept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_home_shelf_no') AS film_home_shelf_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_last_rviewdate') AS film_last_rviewdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'film_rview_by') AS film_rview_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_file_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
