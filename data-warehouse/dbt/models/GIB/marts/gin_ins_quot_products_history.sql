-- source: stg_gin_ins_quot_products  pk: insqp_code
SELECT
  insqp_code,
  insqp_insq_code,
  insqp_quot_code,
  insqp_pro_code,
  insqp_premium,
  insqp_commission,
  insqp_fap,
  insqp_total_si,
  insqp_qp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insqp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_quot_products') }}
ORDER BY insqp_code, valid_from
