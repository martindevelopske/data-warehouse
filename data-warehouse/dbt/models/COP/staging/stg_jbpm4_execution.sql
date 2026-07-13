-- source: COP.tq_crm.jbpm4_execution  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTIVITYNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACTIVITYNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'activityname_')) AS activityname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROCDEFID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROCDEFID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'procdefid_')) AS procdefid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HASVARS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HASVARS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hasvars_')) AS hasvars_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'name_')) AS name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'key_')) AS key_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_')) AS id_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'state_')) AS state_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUSPHISTSTATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'SUSPHISTSTATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'susphiststate_')) AS susphiststate_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_')) AS priority_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HISACTINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HISACTINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hisactinst_')) AS hisactinst_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_')) AS parent_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTANCE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INSTANCE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'instance_')) AS instance_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUPEREXEC_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUPEREXEC_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'superexec_')) AS superexec_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUBPROCINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUBPROCINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'subprocinst_')) AS subprocinst_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARENT_IDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARENT_IDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_idx_')) AS parent_idx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_execution'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
