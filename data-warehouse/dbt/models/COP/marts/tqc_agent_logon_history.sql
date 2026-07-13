-- source: stg_tqc_agent_logon  pk: agnl_session_code
SELECT
  agnl_session_code,
  agnl_agn_code,
  agnl_accc_code,
  agnl_sys_code,
  agnl_logon_dt,
  agnl_logout_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnl_session_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agent_logon') }}
ORDER BY agnl_session_code, valid_from
