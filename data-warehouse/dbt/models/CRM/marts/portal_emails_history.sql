-- source: stg_portal_emails  pk: mail_id
SELECT
  mail_id,
  mail_object,
  mail_sent,
  mail_skipped,
  mail_touched,
  mail_touched_at,
  mail_created_at,
  mail_sent_at,
  mail_source,
  mail_status_response,
  mail_served_by,
  mail_touch_attempts,
  mail_locked_for_processing,
  mail_tbs_date,
  mail_source_system,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mail_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_portal_emails') }}
ORDER BY mail_id, valid_from
