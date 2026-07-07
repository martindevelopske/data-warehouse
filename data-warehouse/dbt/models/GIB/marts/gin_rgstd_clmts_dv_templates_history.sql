-- source: stg_gin_rgstd_clmts_dv_templates  pk: rcdt_code
SELECT
  rcdt_code,
  rcdt_rgcld_code,
  rcdt_template,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rgstd_clmts_dv_templates') }}
ORDER BY rcdt_code, valid_from
