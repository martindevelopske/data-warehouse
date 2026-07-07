-- source: stg_hte_gin_product_sub_classes  pk: rn_
SELECT
  rn_,
  clp_code,
  clp_pol_doc_order_no,
  clp_prg_code,
  clp_pro_code,
  clp_scl_code,
  clp_wef,
  clp_wet,
  clp_version,
  clp_mandatory,
  clp_pro_sht_desc,
  clp_unwr_scr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_product_sub_classes') }}
ORDER BY rn_, valid_from
