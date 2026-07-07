-- source: GIB.tq_gis.load_rejected_pol  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polcnt')    AS polcnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcnt')      AS pcnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errors')   AS errors,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_rejected_pol'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
