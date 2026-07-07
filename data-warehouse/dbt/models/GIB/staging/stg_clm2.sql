-- source: GIB.tq_gis.clm2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paytype')  AS paytype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'regtot')    AS regtot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnos')     AS trnos,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uwyr')      AS uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
