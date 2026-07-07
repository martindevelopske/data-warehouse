-- source: GIB.tq_gis.load_codemap  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_subc') AS new_subc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_pdt')  AS new_pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_pdt')  AS old_pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctype')    AS ctype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_sec')  AS old_sec,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_codemap'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
