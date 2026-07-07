-- source: stg_gin_quotation_slip_clauses  pk: qsc_sbcl_cls_code
SELECT
  qsc_sbcl_cls_code,
  qsc_sbcl_scl_code,
  qsc_pro_sht_desc,
  qsc_pro_code,
  qsc_quos_no,
  qsc_quos_code,
  qsc_sbcl_cls_sht_desc,
  qsc_cls_type,
  qsc_clause,
  qsc_cls_editable,
  qsc_new,
  qsc_header,
  qsc_rownum,
  qsc_product_appl,
  qsc_heading,
  qsc_qsp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsc_sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_clauses') }}
ORDER BY qsc_sbcl_cls_code, valid_from
