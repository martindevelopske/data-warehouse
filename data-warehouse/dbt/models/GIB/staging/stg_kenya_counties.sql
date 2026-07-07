-- source: GIB.tq_gis.kenya_counties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xprovince') AS xprovince,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kmsq')      AS kmsq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pop2009')   AS pop2009,
  JSONExtractString(if(op = 'd', before_data, after_data), 'capital')  AS capital,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'kenya_counties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
