-- source: stg_gin_product_report_groups  pk: prgs_code
SELECT
  prgs_code,
  prgs_description,
  prgs_sht_desc,
  prgs_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_product_report_groups') }}
ORDER BY prgs_code, valid_from
