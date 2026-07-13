-- source: COP.tq_crm.tqc_sys_escalation_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_code')) AS tsel_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_JSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_JSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_jsd_sys_code')) AS tsel_jsd_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_JSD_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEL_JSD_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsel_jsd_jpdl_name')) AS tsel_jsd_jpdl_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_ACTIVITY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEL_ACTIVITY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsel_activity_name')) AS tsel_activity_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_level')) AS tsel_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_assignee')) AS tsel_assignee,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_duration')) AS tsel_duration,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_CC'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_CC'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_cc')) AS tsel_cc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_tsrc_code')) AS tsel_tsrc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsel_msgt_code')) AS tsel_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_escalation_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
