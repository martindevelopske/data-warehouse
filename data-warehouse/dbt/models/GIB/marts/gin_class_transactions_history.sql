-- source: stg_gin_class_transactions  pk: trac_scl_code
SELECT
  trac_scl_code,
  trac_acc_no,
  trac_contra_acc,
  trac_trnt_code,
  trac_default,
  trac_ren_end,
  trac_order,
  trac_tl_lvl_code,
  trac_application_lvl,
  trac_trnt_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trac_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_transactions') }}
ORDER BY trac_scl_code, valid_from
