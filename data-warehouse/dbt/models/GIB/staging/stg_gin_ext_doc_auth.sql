-- source: GIB.tq_gis.gin_ext_doc_auth  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_ref_no') AS eda_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_entry_date') AS eda_entry_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_pol_policy_no') AS eda_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_pol_ren_endos_no') AS eda_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_tob')  AS eda_tob,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eda_comm')  AS eda_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eda_prem')  AS eda_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eda_agnt_agent_code') AS eda_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_agnt_sht_desc') AS eda_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_entry_user') AS eda_entry_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_auth_user') AS eda_auth_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_auth') AS eda_auth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eda_auth_date') AS eda_auth_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ext_doc_auth'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
