-- source: stg_gin_ofp_loss_profit_sch  pk: olp_code
SELECT
  olp_code,
  olp_ipu_code,
  olp_gross_rev_amt,
  olp_limit_desc,
  olp_item_no,
  olp_qr_code,
  olp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY olp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_loss_profit_sch') }}
ORDER BY olp_code, valid_from
