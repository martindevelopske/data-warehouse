-- source: stg_tqc_parameters  pk: param_code
SELECT
  param_code,
  param_name,
  param_value,
  param_status,
  param_desc,
  mail_agent_pwd,
  param_created_by,
  param_created_date,
  param_modified_by,
  param_modified_date,
  param_error_message,
  param_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY param_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_parameters') }}
ORDER BY param_code, valid_from
