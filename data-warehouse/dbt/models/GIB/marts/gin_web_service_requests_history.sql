-- source: stg_gin_web_service_requests  pk: tsr_code
SELECT
  tsr_code,
  tsr_tsrc_code,
  tsr_type,
  tsr_acc_type,
  tsr_acc_code,
  tsr_date,
  tsr_assignee,
  tsr_owner_type,
  tsr_owner_code,
  tsr_status,
  tsr_due_date,
  tsr_resolution_date,
  tsr_summary,
  tsr_description,
  tsr_solution,
  tsr_tcb_code,
  tsr_comm_mode,
  tsr_ref_number,
  tsr_comments,
  tsr_srt_code,
  tsr_sec_comm_mode,
  tsr_reopenned_date,
  tsr_client_status,
  tsr_policy_no,
  tsr_receive_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_service_requests') }}
ORDER BY tsr_code, valid_from
