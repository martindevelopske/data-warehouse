-- source: GIB.tq_gis.gin_agent_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_code')   AS ab_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_scl_code') AS ab_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_acpr_code') AS ab_acpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_agnt_agent_code') AS ab_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_uwyr')   AS ab_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_brn_code') AS ab_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ab_amt')    AS ab_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agent_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
