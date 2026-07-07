-- source: stg_tqc_service_provider_logs  pk: sprl_code
SELECT
  sprl_code,
  sprl_field,
  sprl_old_value,
  sprl_new_value,
  sprl_action,
  sprl_date,
  sprl_spr_code,
  sprl_posted_by,
  sprl_no,
  sprl_browser,
  sprl_remote_addr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_provider_logs') }}
ORDER BY sprl_code, valid_from
