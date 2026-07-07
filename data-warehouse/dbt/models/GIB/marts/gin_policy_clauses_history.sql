-- source: stg_gin_policy_clauses  pk: pocl_sbcl_cls_code
SELECT
  pocl_sbcl_cls_code,
  pocl_cls_sht_desc,
  pocl_sbcl_scl_code,
  pocl_pol_policy_no,
  pocl_pol_ren_endos_no,
  pocl_pol_batch_no,
  pocl_ipu_code,
  plcl_cls_type,
  pocl_clause,
  pocl_cls_editable,
  pocl_new,
  pocl_heading,
  pocl_mandatory,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pocl_sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_clauses') }}
ORDER BY pocl_sbcl_cls_code, valid_from
