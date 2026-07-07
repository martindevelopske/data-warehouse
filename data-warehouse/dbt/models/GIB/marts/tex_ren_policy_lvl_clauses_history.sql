-- source: stg_tex_ren_policy_lvl_clauses  pk: plcl_sbcl_cls_code
SELECT
  plcl_sbcl_cls_code,
  plcl_sbcl_scl_code,
  plcl_clause,
  plcl_sbcl_cls_sht_desc,
  plcl_cls_type,
  plcl_header,
  plcl_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plcl_sbcl_cls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_ren_policy_lvl_clauses') }}
ORDER BY plcl_sbcl_cls_code, valid_from
