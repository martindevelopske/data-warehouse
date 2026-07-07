-- source: stg_gin_motor_trade_internal_sch  pk: mti_code
SELECT
  mti_code,
  mti_ipu_code,
  mti_limit_desc,
  mti_limit_amt,
  mti_qr_code,
  mti_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mti_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_trade_internal_sch') }}
ORDER BY mti_code, valid_from
