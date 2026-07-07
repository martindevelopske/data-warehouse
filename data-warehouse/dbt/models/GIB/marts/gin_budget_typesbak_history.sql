-- source: stg_gin_budget_typesbak  pk: bt_code
SELECT
  bt_code,
  bt_name,
  bt_desc,
  bt_default,
  bt_pro_lvl,
  bt_act_lvl,
  bt_brn_lvl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_budget_typesbak') }}
ORDER BY bt_code, valid_from
