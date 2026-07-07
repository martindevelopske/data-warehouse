-- source: GIB.tq_gis.hte_gin_commissions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_act_code') AS comm_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_application_lvl') AS comm_application_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_bind_code') AS comm_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_code') AS comm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_division_factor') AS comm_division_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_organization_code') AS comm_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_range_from') AS comm_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_range_to') AS comm_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_scl_code') AS comm_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_term_from') AS comm_term_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_term_to') AS comm_term_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_wef') AS comm_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_wet') AS comm_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_comm_rate') AS comm_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_comm_rn_rate') AS comm_comm_rn_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_retainer_rate') AS comm_retainer_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm_version') AS comm_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_agnt_type_sht_desc') AS comm_agnt_type_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_rate_desc') AS comm_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_rate_type') AS comm_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_retainer_desc') AS comm_retainer_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_tl_lvl_code') AS comm_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_trans_code') AS comm_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_trnt_code') AS comm_trnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_commissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
