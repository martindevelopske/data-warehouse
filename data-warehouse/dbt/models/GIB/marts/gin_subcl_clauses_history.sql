-- source: stg_gin_subcl_clauses  pk: sbcl_cls_code
SELECT
  sbcl_cls_code,
  sbcl_cls_sht_desc,
  sbcl_scl_code,
  sbcl_cls_mandatory,
  sbcl_cls_lien_clause,
  sbcl_quot_cls_mandatory,
  sbcl_cls_version,
  sbcl_item_no,
  sbcl_cls_resc_clause,
  sbcl_cls_exp_clause,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subcl_clauses') }}
ORDER BY sbcl_cls_code, valid_from
