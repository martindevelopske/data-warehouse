-- source: stg_tqc_ussd_products  pk: usdp_code
SELECT
  usdp_code,
  usdp_prod_code,
  usdp_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usdp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_ussd_products') }}
ORDER BY usdp_code, valid_from
