-- source: stg_gin_trans_lvl_accounts  pk: tla_code
SELECT
  tla_code,
  tla_trnt_code,
  tla_gl_acc,
  tla_contra_gl_acc,
  tla_btr_trans_code,
  tla_trnt_type,
  tla_frgn_acc_no,
  tla_frgn_contra_acc_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tla_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trans_lvl_accounts') }}
ORDER BY tla_code, valid_from
