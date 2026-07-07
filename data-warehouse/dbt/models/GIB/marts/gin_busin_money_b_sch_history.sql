-- source: stg_gin_busin_money_b_sch  pk: bmsb_code
SELECT
  bmsb_code,
  bmsb_ipu_code,
  bmsb_make,
  bmsb_safe_method,
  bmsb_year_make,
  bmsb_size,
  bmsb_weight,
  bmsb_itemno,
  bmsb_qr_code,
  bmsb_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bmsb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_money_b_sch') }}
ORDER BY bmsb_code, valid_from
