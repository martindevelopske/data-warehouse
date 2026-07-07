-- source: stg_gin_product_promotions  pk: prpr_code
SELECT
  prpr_code,
  prpr_pro_code,
  prpr_binder_code,
  prpr_promo_name,
  prpr_wef,
  prpr_wet,
  prpr_pro_prerequisite,
  prpr_accomodation,
  prpr_minimum_premium,
  prpr_promo_details,
  prpr_picture,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prpr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_product_promotions') }}
ORDER BY prpr_code, valid_from
