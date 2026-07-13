-- source: COP.tq_crm.tqc_user_group_categories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')) AS usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_GROUP_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_GROUP_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_group_type')) AS usr_group_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type_sht_desc')) AS usr_type_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_ID_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_ID_SERIAL_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_id_serial_format')) AS usr_id_serial_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_BRANCH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_BRANCH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_branch_code')) AS usr_branch_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_TYPE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_TYPE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_type_id')) AS usr_type_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_group_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
