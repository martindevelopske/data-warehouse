-- source: stg_gin_cert_cancel_reason_270125  pk: rccr_code
SELECT
  rccr_code,
  rccr_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rccr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_cancel_reason_270125') }}
ORDER BY rccr_code, valid_from
