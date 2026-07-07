-- source: stg_gin_clmts_dv_perils  pk: cdp_code
SELECT
  cdp_code,
  cdp_cmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clmts_dv_perils') }}
ORDER BY cdp_code, valid_from
