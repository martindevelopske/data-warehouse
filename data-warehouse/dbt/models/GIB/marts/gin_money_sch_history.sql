-- source: stg_gin_money_sch  pk: msh_code
SELECT
  msh_code,
  msh_ipu_code,
  msh_safe_name,
  msh_safe_fix_method,
  msh_safe_make_yr,
  msh_safe_size,
  msh_safe_wght,
  msh_itemno,
  msh_purchase_dt,
  msh_new_sec_hand,
  msh_cost_price,
  msh_present_est_val,
  msh_qr_code,
  msh_qsr_code,
  msh_make,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY msh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_money_sch') }}
ORDER BY msh_code, valid_from
