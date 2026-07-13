-- source: stg_tqc_agent_logs  pk: agnl_code
SELECT
  agnl_code,
  agnl_field,
  agnl_old_value,
  agnl_new_value,
  agnl_action,
  agnl_date,
  agnl_agn_code,
  agnl_posted_by,
  agnl_no,
  agnl_browser,
  agnl_remote_addr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agent_logs') }}
ORDER BY agnl_code, valid_from
