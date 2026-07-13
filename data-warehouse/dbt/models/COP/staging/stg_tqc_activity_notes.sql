-- source: COP.tq_crm.tqc_activity_notes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ANT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_code')) AS ant_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ANT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_acc_code')) AS ant_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_CONTACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ANT_CONTACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_contact_code')) AS ant_contact_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ANT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ant_subject')) AS ant_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_NOTES'), JSONExtractString(if(op = 'd', before_data, after_data), 'ANT_NOTES'), JSONExtractString(if(op = 'd', before_data, after_data), 'ant_notes')) AS ant_notes,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_ATTACHMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ANT_ATTACHMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ant_attachment')) AS ant_attachment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ANT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ant_act_code')) AS ant_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_ATTACHMENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ANT_ATTACHMENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ant_attachment_type')) AS ant_attachment_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ANT_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ANT_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ant_file_name')) AS ant_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_activity_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
