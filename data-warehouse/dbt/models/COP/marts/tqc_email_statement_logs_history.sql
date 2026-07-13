-- source: stg_tqc_email_statement_logs  pk: eml_stmt_code
SELECT
  eml_stmt_code,
  eml_stmt_email_to,
  eml_stmt_subject,
  eml_stmt_rpt_name,
  eml_stmt_email_from,
  eml_stmt_message,
  eml_stmt_client_code,
  eml_stmt_agn_code,
  eml_stmt_type,
  eml_stmt_send_dt,
  eml_stmt_sent_by,
  eml_stmt_policy_no,
  eml_stmt_cmb_claim_no,
  eml_stmt_memo_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eml_stmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_email_statement_logs') }}
ORDER BY eml_stmt_code, valid_from
