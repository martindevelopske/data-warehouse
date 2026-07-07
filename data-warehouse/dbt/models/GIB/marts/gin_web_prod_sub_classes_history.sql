-- source: stg_gin_web_prod_sub_classes  pk: wpscl_code
SELECT
  wpscl_code,
  wpscl_wprodc_id,
  wpscl_scl_code,
  wpscl_scl_sht_desc,
  wpscl_scl_desc,
  wpscl_scl_img_url,
  wpscl_scl_read_more_url,
  wpscl_scl_order,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wpscl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_prod_sub_classes') }}
ORDER BY wpscl_code, valid_from
