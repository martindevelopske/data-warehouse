-- source: stg_tqc_error_log  pk: errl_id
SELECT
  errl_id,
  errl_context,
  errl_text,
  errl_call_stack,
  errl_created_on,
  errl_created_by,
  errl_changed_on,
  errl_changed_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY errl_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_error_log') }}
ORDER BY errl_id, valid_from
