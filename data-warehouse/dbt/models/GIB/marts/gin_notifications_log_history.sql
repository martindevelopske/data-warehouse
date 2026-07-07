-- source: stg_gin_notifications_log  pk: nl_code
SELECT
  nl_code,
  nl_type,
  nl_message,
  nl_recipient_address,
  nl_sender_address,
  nl_subject,
  nl_response,
  nl_response_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY nl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notifications_log') }}
ORDER BY nl_code, valid_from
