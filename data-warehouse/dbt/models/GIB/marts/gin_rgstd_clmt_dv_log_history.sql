-- source: stg_gin_rgstd_clmt_dv_log  pk: rgcd_code
SELECT
  rgcd_code,
  rgcd_reg_clmt_code,
  rgcd_date_changed,
  rgcd_div_no,
  rgcd_status,
  rgcd_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rgcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_rgstd_clmt_dv_log') }}
ORDER BY rgcd_code, valid_from
