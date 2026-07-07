-- source: GIB.tq_gis.err_clm  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_claim') AS old_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_claim') AS new_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errm')     AS errm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldclaim_no') AS oldclaim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'newclaim_no') AS newclaim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err')      AS err,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'err_clm'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
