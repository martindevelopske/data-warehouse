-- source: GIB.tq_gis.gin_xol_trt_broker_reinsurers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrbr_xolp_code') AS xtrbr_xolp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrbr_agnt_agent_code') AS xtrbr_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xtrbr_agnt_sht_desc') AS xtrbr_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrbr_xols_code') AS xtrbr_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrbr_uw_year') AS xtrbr_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrbr_comp_rate') AS xtrbr_comp_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_trt_broker_reinsurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
