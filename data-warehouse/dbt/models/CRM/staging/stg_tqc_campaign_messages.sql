-- source: CRM.tq_crm.tqc_campaign_messages  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmsg_code') AS cmsg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_type') AS cmsg_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmsg_cmp_code') AS cmsg_cmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_subj') AS cmsg_subj,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_body') AS cmsg_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_status') AS cmsg_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_date') AS cmsg_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmsg_send_all') AS cmsg_send_all,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_campaign_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
