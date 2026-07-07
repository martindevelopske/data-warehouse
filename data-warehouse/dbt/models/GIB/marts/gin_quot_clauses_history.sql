-- source: stg_gin_quot_clauses  pk: qc_cls_code
SELECT
  qc_cls_code,
  qc_cls_sht_desc,
  qc_pro_code,
  qc_quot_code,
  qc_quot_no,
  qc_quot_revision_no,
  qc_qp_code,
  qc_clause,
  qc_cls_editable,
  qc_sbcl_scl_code,
  qc_cls_type,
  qrc_cls_type,
  qc_cls_heading,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qc_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_clauses') }}
ORDER BY qc_cls_code, valid_from
