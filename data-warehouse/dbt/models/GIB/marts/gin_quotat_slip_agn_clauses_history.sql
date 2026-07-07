-- source: stg_gin_quotat_slip_agn_clauses  pk: qsac_sbcl_cls_code
SELECT
  qsac_sbcl_cls_code,
  qsac_sbcl_scl_code,
  qsac_pro_sht_desc,
  qsac_pro_code,
  qsac_quos_no,
  qsac_quos_code,
  qsac_sbcl_cls_sht_desc,
  qsac_cls_type,
  qsac_clause,
  qsac_cls_editable,
  qsac_new,
  qsac_header,
  qsac_rownum,
  qsac_product_appl,
  qsac_heading,
  qsac_qsp_code,
  qsac_qspa_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsac_sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotat_slip_agn_clauses') }}
ORDER BY qsac_sbcl_cls_code, valid_from
