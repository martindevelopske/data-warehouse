-- source: stg_gin_web_pol_notifications  pk: poln_code
SELECT
  poln_code,
  poln_mode,
  poln_recipient,
  poln_message,
  poln_attachment,
  poln_subject,
  poln_batch_no,
  poln_sent,
  poln_fail_reason,
  poln_tran_type,
  poln_cc,
  polin_date_sent,
  poln_date_sent,
  poln_prepared_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poln_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_pol_notifications') }}
ORDER BY poln_code, valid_from
