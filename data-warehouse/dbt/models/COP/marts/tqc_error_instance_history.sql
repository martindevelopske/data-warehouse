-- source: stg_tqc_error_instance  pk: erri_id
SELECT
  erri_id,
  erri_err_id,
  erri_error_stack,
  erri_call_stack,
  erri_message,
  erri_system_error_code,
  erri_system_error_message,
  erri_environment_info,
  erri_created_on,
  erri_created_by,
  erri_changed_on,
  erri_changed_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY erri_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_error_instance') }}
ORDER BY erri_id, valid_from
