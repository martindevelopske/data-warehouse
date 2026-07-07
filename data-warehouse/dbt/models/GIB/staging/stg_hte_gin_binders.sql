-- source: GIB.tq_gis.hte_gin_binders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_act_code') AS bind_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_cur_code') AS bind_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_default') AS bind_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_max_exposure') AS bind_max_exposure,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_mobile_enabled') AS bind_mobile_enabled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_new_bind_code') AS bind_new_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_pol_batch_no') AS bind_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_pro_code') AS bind_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_type') AS bind_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_web_default') AS bind_web_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_agnt_agent_code') AS bind_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_code') AS bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bind_scl_code') AS bind_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_wef_date') AS bind_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_wet_date') AS bind_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bin_pro_sht_desc') AS bin_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_agnt_sht_desc') AS bind_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_pro_sht_desc') AS bind_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_comm_type') AS bind_comm_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_lta_type') AS bind_lta_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_policy_no') AS bind_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_sht_desc') AS bind_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_contract_doc') AS bind_contract_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_name') AS bind_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bind_remarks') AS bind_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_binders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
