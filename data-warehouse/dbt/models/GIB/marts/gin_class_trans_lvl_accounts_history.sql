-- source: stg_gin_class_trans_lvl_accounts  pk: ctla_code
SELECT
  ctla_code,
  ctla_trac_trnt_code,
  ctla_trac_scl_code,
  ctla_gl_acc,
  ctla_contra_gl_acc,
  ctla_btr_trans_code,
  ctla_trnt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctla_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_trans_lvl_accounts') }}
ORDER BY ctla_code, valid_from
