-- source: GIB.tq_gis.print_stats  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'month')     AS month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usercd')   AS usercd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_name') AS user_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'printer')  AS printer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'use_type') AS use_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wh_pages')  AS wh_pages,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cl_pages')  AS cl_pages,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'print_stats'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
