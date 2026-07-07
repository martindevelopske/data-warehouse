-- source: stg_gin_profit_loss_items  pk: gpli_code
SELECT
  gpli_code,
  gpli_item,
  gpli_description,
  gpli_sum_insured,
  gpli_ipu_code,
  gpli_qr_code,
  gpli_qsr_code,
  gpli_item_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpli_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_profit_loss_items') }}
ORDER BY gpli_code, valid_from
