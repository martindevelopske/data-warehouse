-- source: stg_gin_web_quote_travellers  pk: gtrvl_code
SELECT
  gtrvl_code,
  qtrvl_quot_code,
  qtrvl_qp_code,
  qtrvl_age_range,
  qtrvl_gs_code,
  qtrvl_count,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtrvl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_quote_travellers') }}
ORDER BY gtrvl_code, valid_from
