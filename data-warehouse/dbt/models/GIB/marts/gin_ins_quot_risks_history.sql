-- source: stg_gin_ins_quot_risks  pk: insqr_code
SELECT
  insqr_code,
  insqr_insqp_code,
  insqr_qr_code,
  insqr_quot_code,
  insqr_bind_code,
  insqr_premium,
  insqr_commission,
  insqr_value,
  insqr_com_rate,
  insqr_min_premium_used,
  insqr_fp,
  insqr_annual_prem,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insqr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_quot_risks') }}
ORDER BY insqr_code, valid_from
