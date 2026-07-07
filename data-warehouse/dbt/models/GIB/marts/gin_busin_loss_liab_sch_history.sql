-- source: stg_gin_busin_loss_liab_sch  pk: bll_code
SELECT
  bll_code,
  bll_ipu_code,
  bll_limit,
  bll_limit_amt,
  bll_qr_code,
  bll_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bll_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_loss_liab_sch') }}
ORDER BY bll_code, valid_from
