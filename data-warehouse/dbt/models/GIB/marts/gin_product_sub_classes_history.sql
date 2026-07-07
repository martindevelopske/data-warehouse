-- source: stg_gin_product_sub_classes  pk: clp_pro_code
SELECT
  clp_pro_code,
  clp_pro_sht_desc,
  clp_scl_code,
  clp_code,
  clp_prg_code,
  clp_mandatory,
  clp_wef,
  clp_wet,
  clp_unwr_scr_code,
  clp_sect_desc,
  clp_sec_order,
  clp_new_pro_code,
  clp_new_scl_code,
  clp_v4_unwr_scr_code,
  clp_pol_doc_order_no,
  clp_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clp_pro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_product_sub_classes') }}
ORDER BY clp_pro_code, valid_from
