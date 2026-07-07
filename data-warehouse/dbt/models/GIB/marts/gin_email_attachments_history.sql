-- source: stg_gin_email_attachments  pk: ema_code
SELECT
  ema_code,
  ema_not_code,
  ema_rpt_code,
  ema_description,
  ema_msgt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ema_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_email_attachments') }}
ORDER BY ema_code, valid_from
