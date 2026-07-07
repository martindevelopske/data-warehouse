-- source: CRM.tq_crm.jbpm4_execution  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'activityname_') AS activityname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'procdefid_') AS procdefid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hasvars_')  AS hasvars_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'susphiststate_') AS susphiststate_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hisactinst_') AS hisactinst_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_')   AS parent_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'instance_') AS instance_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'superexec_') AS superexec_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'subprocinst_') AS subprocinst_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_idx_') AS parent_idx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'jbpm4_execution'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
