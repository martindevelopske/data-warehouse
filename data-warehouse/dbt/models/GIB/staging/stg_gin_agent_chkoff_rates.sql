-- source: GIB.tq_gis.gin_agent_chkoff_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_code')  AS acr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_agnt_agent_code') AS acr_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_rate')  AS acr_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acr_date_from') AS acr_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acr_date_to') AS acr_date_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acr_rate_type') AS acr_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agent_chkoff_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
