-- source: stg_portal_sms  pk: sms_id
SELECT
  sms_id,
  sms_object,
  sms_sent,
  sms_skipped,
  sms_touched,
  sms_touched_at,
  sms_created_at,
  sms_sent_at,
  sms_source,
  sms_status_response,
  sms_served_by,
  sms_touch_attempts,
  sms_locked_for_processing,
  sms_tbs_date,
  sms_source_system,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sms_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_portal_sms') }}
ORDER BY sms_id, valid_from
