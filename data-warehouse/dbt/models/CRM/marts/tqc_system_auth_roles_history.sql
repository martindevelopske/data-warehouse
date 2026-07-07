-- source: stg_tqc_system_auth_roles  pk: sar_code
SELECT
  sar_code,
  sar_name,
  sar_sys_code,
  sar_debit_limit,
  sar_credit_limit,
  sar_saa_code,
  sar_pro_code,
  sar_pro_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sar_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_auth_roles') }}
ORDER BY sar_code, valid_from
