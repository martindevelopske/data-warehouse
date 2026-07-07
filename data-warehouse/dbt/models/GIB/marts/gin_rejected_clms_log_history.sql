-- source: stg_gin_rejected_clms_log  pk: rcl_claim_no
SELECT
  rcl_claim_no,
  rcl_rejected,
  rcl_reasons_rejected,
  rcl_rejected_by,
  rcl_rejected_dt,
  rcl_mail_sent,
  rcl_mail_sent_dt,
  rcl_cc_mail,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcl_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rejected_clms_log') }}
ORDER BY rcl_claim_no, valid_from
