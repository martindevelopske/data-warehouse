-- source: stg_gin_xol_arrgm_order_ranges  pk: xolor_code
SELECT
  xolor_code,
  xolor_xas_code,
  xolor_order_name,
  xolor_order_from,
  xolor_order_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolor_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgm_order_ranges') }}
ORDER BY xolor_code, valid_from
