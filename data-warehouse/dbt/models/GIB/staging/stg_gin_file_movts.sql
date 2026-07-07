-- source: GIB.tq_gis.gin_file_movts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fmvt_code') AS fmvt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_film_file_no') AS fmvt_film_file_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_from_user') AS fmvt_from_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_from_dept') AS fmvt_from_dept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_date') AS fmvt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_to_user') AS fmvt_to_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_to_dept') AS fmvt_to_dept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_user') AS fmvt_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_remarks') AS fmvt_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fmvt_handling_type') AS fmvt_handling_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_file_movts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
