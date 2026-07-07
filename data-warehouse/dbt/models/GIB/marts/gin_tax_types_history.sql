-- source: stg_gin_tax_types  pk: tax_code
SELECT
  tax_code,
  tax_desc,
  tax_default,
  tax_ren_end,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tax_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tax_types') }}
ORDER BY tax_code, valid_from
