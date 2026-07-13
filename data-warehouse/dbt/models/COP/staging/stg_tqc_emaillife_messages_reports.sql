-- source: COP.tq_crm.tqc_emaillife_messages_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'REP_MSG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REP_MSG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_msg_code')) AS rep_msg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REP_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REP_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_email_code')) AS rep_email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REP_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REP_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rep_rpt_code')) AS rep_rpt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_emaillife_messages_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
