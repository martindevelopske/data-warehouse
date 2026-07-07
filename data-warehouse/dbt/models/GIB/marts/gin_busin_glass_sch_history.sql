-- source: stg_gin_busin_glass_sch  pk: bgls_code
SELECT
  bgls_code,
  bgls_ipu_code,
  bgls_item,
  bgls_limit_amt,
  bgls_item_no,
  bgls_qr_code,
  bgls_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bgls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_glass_sch') }}
ORDER BY bgls_code, valid_from
