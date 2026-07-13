-- source: stg_tqc_product_attributes  pk: tpa_code
SELECT
  tpa_code,
  tpa_system,
  tpa_prod_code,
  tpa_prod_shtdesc,
  tpa_prod_desc,
  tpa_prod_narration,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_product_attributes') }}
ORDER BY tpa_code, valid_from
