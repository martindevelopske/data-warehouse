-- source: stg_gin_profit_loss  pk: gpl_item
SELECT
  gpl_item,
  gpl_description,
  gpl_sum_insured,
  gpl_ipu_code,
  gpl_indemnity_rate,
  gpl_indemnity_prd,
  gpl_business,
  gpl_qr_code,
  gpl_qsr_code,
  gpl_code,
  gpl_excess_time,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpl_item ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_profit_loss') }}
ORDER BY gpl_item, valid_from
