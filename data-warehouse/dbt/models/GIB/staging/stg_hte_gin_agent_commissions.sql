-- source: GIB.tq_gis.hte_gin_agent_commissions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_act_code') AS agcom_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_agnt_agent_code') AS agcom_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_application_lvl') AS agcom_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_bind_code') AS agcom_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_code') AS agcom_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_comm_type') AS agcom_comm_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_division_factor') AS agcom_division_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_multiplier_rate') AS agcom_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_organization_code') AS agcom_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_range_from') AS agcom_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_range_to') AS agcom_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_scl_code') AS agcom_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_term_from') AS agcom_term_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_term_to') AS agcom_term_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_version') AS agcom_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_wef') AS agcom_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_wet') AS agcom_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agcom_agcom_rate') AS agcom_agcom_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_created_by') AS agcom_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_lta_type') AS agcom_lta_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_rate_desc') AS agcom_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_rate_type') AS agcom_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_trans_code') AS agcom_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agcom_trnt_code') AS agcom_trnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_agent_commissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
