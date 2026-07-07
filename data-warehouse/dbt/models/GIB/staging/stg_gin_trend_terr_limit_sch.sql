-- source: GIB.tq_gis.gin_trend_terr_limit_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trndte_code') AS trndte_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trndte_ipu_code') AS trndte_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trndte_territ_limits') AS trndte_territ_limits,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trend_terr_limit_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
