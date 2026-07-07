-- source: stg_gin_busin_loss_profit_sch  pk: blp_code
SELECT
  blp_code,
  blp_ipu_code,
  blp_item,
  blp_si,
  blp_item_no,
  blp_qr_code,
  blp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY blp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_loss_profit_sch') }}
ORDER BY blp_code, valid_from
