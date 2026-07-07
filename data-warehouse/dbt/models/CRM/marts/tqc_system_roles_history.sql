-- source: stg_tqc_system_roles  pk: srl_code
SELECT
  srl_code,
  srl_sys_code,
  srl_name,
  srl_crt_date,
  srl_sht_desc,
  srl_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_roles') }}
ORDER BY srl_code, valid_from
