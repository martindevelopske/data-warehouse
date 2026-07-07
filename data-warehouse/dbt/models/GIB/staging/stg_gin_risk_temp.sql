-- source: GIB.tq_gis.gin_risk_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rtm_code')  AS rtm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rtm_pol_batch_no') AS rtm_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rtm_prp_code') AS rtm_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
