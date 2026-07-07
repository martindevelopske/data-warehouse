-- source: stg_gin_profit_loss_exp  pk: gple_code
SELECT
  gple_code,
  gple_item_no,
  gple_desc,
  gple_limit_amt,
  gple_gpl_code,
  gple_ipu_code,
  gple_qr_code,
  gple_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gple_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_profit_loss_exp') }}
ORDER BY gple_code, valid_from
