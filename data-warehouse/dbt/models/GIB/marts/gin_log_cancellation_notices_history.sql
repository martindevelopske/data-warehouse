-- source: stg_gin_log_cancellation_notices  pk: glcn_code
SELECT
  glcn_code,
  glcn_date,
  glcn_pol_batch_no,
  glcn_agn_code,
  glcn_client_code,
  glcn_brn_code,
  glcn_mail_sent,
  glcn_mail_sent_date,
  glcn_outstanding_balance,
  glcn_outdanding_days,
  glcn_mail_recepient,
  glcn_mail_sent_count,
  glcn_mail_error,
  glcn_curr_symbol,
  glcn_policy_cancelled,
  glcn_cancelled_batch_no,
  glcn_cc_eternal,
  glcn_cc_email,
  glcn_mtran_balance,
  glcn_mtran_net_amt,
  glcn_mail_sent_ext,
  glcn_bcc_eternal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY glcn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_log_cancellation_notices') }}
ORDER BY glcn_code, valid_from
