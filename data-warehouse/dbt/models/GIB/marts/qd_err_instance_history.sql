-- source: stg_qd_err_instance  pk: id
SELECT
  id,
  error_id,
  error_stack,
  call_stack,
  message,
  system_error_code,
  system_error_message,
  environment_info,
  created_on,
  created_by,
  changed_on,
  changed_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qd_err_instance') }}
ORDER BY id, valid_from
