-- source: GIB.tq_gis.test_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'no')        AS no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'descrip')  AS descrip,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'est_anual_sal') AS est_anual_sal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
