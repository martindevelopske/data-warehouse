-- source: COP.tq_crm.jbpm4_hist_detail  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USERID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'USERID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'userid_')) AS userid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'time_')) AS time_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')) AS hproci_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HPROCIIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HPROCIIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hprociidx_')) AS hprociidx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HACTI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HACTI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hacti_')) AS hacti_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HACTIIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HACTIIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hactiidx_')) AS hactiidx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')) AS htask_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HTASKIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HTASKIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'htaskidx_')) AS htaskidx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HVAR_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HVAR_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hvar_')) AS hvar_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HVARIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HVARIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hvaridx_')) AS hvaridx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MESSAGE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'MESSAGE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'message_')) AS message_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLD_INT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OLD_INT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_int_')) AS old_int_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEW_INT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEW_INT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_int_')) AS new_int_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLD_STR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'OLD_STR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'old_str_')) AS old_str_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEW_STR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NEW_STR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'new_str_')) AS new_str_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OLD_TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'OLD_TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'old_time_')) AS old_time_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEW_TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NEW_TIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'new_time_')) AS new_time_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_')) AS parent_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARENT_IDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARENT_IDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_idx_')) AS parent_idx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_hist_detail'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
