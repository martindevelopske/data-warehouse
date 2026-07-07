-- source: stg_gin_gl_trans_test  pk: gltran_trnt_code
SELECT
  gltran_trnt_code,
  gltran_gltran_acc,
  gltran_contra_acc,
  gltran_u_c_trans,
  gltran_scl_code,
  gltran_btr_trans_code,
  gltran_level,
  gltran_type,
  trnt_appl_trans_type_lvl,
  trnt_local_foreign_split,
  frgn_or_local,
  gltran_gltran_f_acc,
  gltran_contra_f_acc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gltran_trnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gl_trans_test') }}
ORDER BY gltran_trnt_code, valid_from
