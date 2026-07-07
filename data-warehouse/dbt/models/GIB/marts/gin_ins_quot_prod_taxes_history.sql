-- source: stg_gin_ins_quot_prod_taxes  pk: insqt_code
SELECT
  insqt_code,
  insqt_insqp_code,
  insqt_qpt_code,
  insqt_tax_amount,
  insqt_rate,
  insqt_rate_type,
  insqt_rate_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insqt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_quot_prod_taxes') }}
ORDER BY insqt_code, valid_from
