-- source: CRM.tq_crm.tqc_serv_requests  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_code')  AS tsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_tsrc_code') AS tsr_tsrc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_type') AS tsr_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_acc_type') AS tsr_acc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_acc_code') AS tsr_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_date') AS tsr_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_assignee') AS tsr_assignee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_owner_type') AS tsr_owner_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_owner_code') AS tsr_owner_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_status') AS tsr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_due_date') AS tsr_due_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_resolution_date') AS tsr_resolution_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_summary') AS tsr_summary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_description') AS tsr_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_solution') AS tsr_solution,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_tcb_code') AS tsr_tcb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_comm_mode') AS tsr_comm_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_ref_number') AS tsr_ref_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_sec_comm_mode') AS tsr_sec_comm_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_comments') AS tsr_comments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_srt_code') AS tsr_srt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_reopenned_date') AS tsr_reopenned_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_client_status') AS tsr_client_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_policy_no') AS tsr_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_receive_date') AS tsr_receive_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_reporter') AS tsr_reporter,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_capturedate') AS tsr_capturedate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_closed_by') AS tsr_closed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_requests'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
