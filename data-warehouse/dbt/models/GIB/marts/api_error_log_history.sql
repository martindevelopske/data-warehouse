-- source: stg_api_error_log  pk: eer_code
SELECT
  eer_code,
  eer_request_id,
  eer_error_code,
  eer_error_message,
  eer_backtrace,
  eer_callstack,
  eer_created_on,
  eer_created_by,
  eer_level,
  eer_debug_msg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eer_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_error_log') }}
ORDER BY eer_code, valid_from
