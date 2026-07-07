-- source: GIB.tq_gis.load_pol_no_agent  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'newpolno') AS newpolno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldpol')   AS oldpol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agntcode')  AS agntcode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_pol_no_agent'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
