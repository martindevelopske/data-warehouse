-- source: stg_tqc_org_division_levels_type  pk: dlt_code
SELECT
  dlt_code,
  dlt_sys_code,
  dlt_desc,
  dlt_act_code,
  dlt_code_val,
  dlt_type,
  dlt_head_act_code,
  dlt_int_code,
  dlt_pay_intermediary,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dlt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_org_division_levels_type') }}
ORDER BY dlt_code, valid_from
