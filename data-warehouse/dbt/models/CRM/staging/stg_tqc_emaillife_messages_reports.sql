-- source: CRM.tq_crm.tqc_emaillife_messages_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_msg_code') AS rep_msg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_email_code') AS rep_email_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_rpt_code') AS rep_rpt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_emaillife_messages_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
