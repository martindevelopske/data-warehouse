-- source: stg_gin_group_sub_products  pk: gsp_code
SELECT
  gsp_code,
  gsp_name,
  gsp_wprodc_code,
  gsp_currency,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_group_sub_products') }}
ORDER BY gsp_code, valid_from
