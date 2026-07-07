-- source: GIB.tq_gis.gin_agent_commissions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_code') AS agcom_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_trnt_code') AS agcom_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_agcom_rate') AS agcom_agcom_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_wef') AS agcom_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_wet') AS agcom_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_scl_code') AS agcom_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_act_code') AS agcom_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_bind_code') AS agcom_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_rate_desc') AS agcom_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_division_factor') AS agcom_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_rate_type') AS agcom_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_range_from') AS agcom_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_range_to') AS agcom_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_application_lvl') AS agcom_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_agnt_agent_code') AS agcom_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_trans_code') AS agcom_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_max_comm_amt') AS agcom_max_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_min_comm_amt') AS agcom_min_comm_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agent_commissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
