-- source: GIB.tq_gis.master_rcts_wth_wrng_pol  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debitmtranno') AS debitmtranno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rctmtranno') AS rctmtranno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drref')    AS drref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rctotherref') AS rctotherref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drpolicy') AS drpolicy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rctpolicy') AS rctpolicy,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'master_rcts_wth_wrng_pol'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
