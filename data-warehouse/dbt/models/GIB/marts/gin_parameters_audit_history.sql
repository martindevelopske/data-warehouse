-- source: stg_gin_parameters_audit  pk: new_param_name
SELECT
  new_param_name,
  new_param_value,
  new_param_status,
  old_param_name,
  old_param_value,
  old_param_status,
  changed_by,
  change_dt,
  changed_machine,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY new_param_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_parameters_audit') }}
ORDER BY new_param_name, valid_from
