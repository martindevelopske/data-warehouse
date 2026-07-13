-- source: stg_tqc_campaign_products  pk: cpro_code
SELECT
  cpro_code,
  cpro_pro_code,
  cpro_sht_desc,
  cpro_cmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_campaign_products') }}
ORDER BY cpro_code, valid_from
