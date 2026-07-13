-- source: COP.tq_crm.tqc_serv_requests  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_code')) AS tsr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_tsrc_code')) AS tsr_tsrc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_type')) AS tsr_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_acc_type')) AS tsr_acc_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_acc_code')) AS tsr_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_date')) AS tsr_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_assignee')) AS tsr_assignee,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_OWNER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_OWNER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_owner_type')) AS tsr_owner_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_OWNER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_OWNER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_owner_code')) AS tsr_owner_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_status')) AS tsr_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_DUE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_DUE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_due_date')) AS tsr_due_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_RESOLUTION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_RESOLUTION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_resolution_date')) AS tsr_resolution_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SUMMARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_SUMMARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_summary')) AS tsr_summary,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_description')) AS tsr_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SOLUTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_SOLUTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_solution')) AS tsr_solution,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_tcb_code')) AS tsr_tcb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_comm_mode')) AS tsr_comm_mode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_REF_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_REF_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_ref_number')) AS tsr_ref_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SEC_COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_SEC_COMM_MODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_sec_comm_mode')) AS tsr_sec_comm_mode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_comments')) AS tsr_comments,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_srt_code')) AS tsr_srt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_REOPENNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_REOPENNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_reopenned_date')) AS tsr_reopenned_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_CLIENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_CLIENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_client_status')) AS tsr_client_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_policy_no')) AS tsr_policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_RECEIVE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_RECEIVE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_receive_date')) AS tsr_receive_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_REPORTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_REPORTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_reporter')) AS tsr_reporter,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_CAPTUREDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_CAPTUREDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_capturedate')) AS tsr_capturedate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_CLOSED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_CLOSED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_closed_by')) AS tsr_closed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_requests'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
