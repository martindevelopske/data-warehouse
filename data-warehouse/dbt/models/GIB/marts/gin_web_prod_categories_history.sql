-- source: stg_gin_web_prod_categories  pk: wprodc_code
SELECT
  wprodc_code,
  wprodc_img_url,
  wprodc_sht_desc,
  wprodc_desc,
  wprodc_img,
  wprodc_nav_url,
  wprodc_ref_code,
  wprodc_created_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wprodc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_prod_categories') }}
ORDER BY wprodc_code, valid_from
