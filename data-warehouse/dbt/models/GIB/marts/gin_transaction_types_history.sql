-- source: stg_gin_transaction_types  pk: trnt_code
SELECT
  trnt_code,
  trnt_desc,
  trnt_gl_code,
  trnt_type,
  trnt_tl_lvl_code,
  trnt_application_lvl,
  trnt_scl_applicable,
  trnt_reorder,
  trnt_renewal_endos,
  trnt_mandatory,
  trnt_contra_gl_code,
  trnt_acc_type,
  trnt_apply_nb,
  trnt_apply_sp,
  trnt_apply_rn,
  trnt_apply_en,
  trnt_apply_cn,
  trnt_apply_ex,
  trnt_apply_dc,
  trnt_apply_re,
  trnt_org_type,
  trnt_appl_trans_type_lvl,
  trnt_local_foreign_split,
  trnt_frgn_acc_no,
  trnt_frgn_contra_acc_no,
  trnt_trans_code,
  trnt_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_transaction_types') }}
ORDER BY trnt_code, valid_from
