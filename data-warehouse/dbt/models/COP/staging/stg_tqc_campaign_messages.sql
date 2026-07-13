-- source: COP.tq_crm.tqc_campaign_messages  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMSG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmsg_code')) AS cmsg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_type')) AS cmsg_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMSG_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmsg_cmp_code')) AS cmsg_cmp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_subj')) AS cmsg_subj,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_body')) AS cmsg_body,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_status')) AS cmsg_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_date')) AS cmsg_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMSG_SEND_ALL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMSG_SEND_ALL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_send_all')) AS cmsg_send_all,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_campaign_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
