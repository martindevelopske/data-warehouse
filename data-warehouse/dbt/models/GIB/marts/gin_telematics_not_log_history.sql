-- source: stg_gin_telematics_not_log  pk: tnt_code
SELECT
  tnt_code,
  tnt_notification_id,
  tnt_notification_type,
  tnt_date_created,
  tnt_policy_id,
  tnt_regist_url,
  tnt_regist_policy_no,
  tnt_email_body,
  tnt_email_subject,
  tnt_formatted_notif,
  tnt_retrieval_date,
  tnt_sent_status,
  tnt_sent_date,
  tnt_not_type,
  tnt_pol_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_telematics_not_log') }}
ORDER BY tnt_code, valid_from
