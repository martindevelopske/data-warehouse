-- source: GIB.tq_gis.gin_ren_policy_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polex_code') AS polex_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polex_amount') AS polex_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polex_rate_type') AS polex_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polex_comments') AS polex_comments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polex_ipu_code') AS polex_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polex_ipp_code') AS polex_ipp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_policy_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
