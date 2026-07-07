-- source: GIB.tq_gis.do_risk_notes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency')   AS agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdt')      AS pdt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'boxfile')  AS boxfile,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'do_risk_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
