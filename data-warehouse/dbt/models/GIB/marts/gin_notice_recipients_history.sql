-- source: stg_gin_notice_recipients  pk: gnr_code
SELECT
  gnr_code,
  gnr_grnd_code,
  gnr_recipient_type,
  gnr_recipient_code,
  gnr_recipient_name,
  gnr_channel_type,
  gnr_recipient_address,
  gnr_status,
  gnr_sent_date,
  gnr_attempt_count,
  gnr_last_attempt_date,
  gnr_created_date,
  gnr_modified_date,
  gnr_sent_by,
  gnr_subject,
  gnr_body,
  gnr_body_plain,
  gnr_cc_addresses,
  gnr_bcc_addresses,
  gnr_additional_parties,
  gnr_comments,
  gnr_error_message,
  gnr_scheduled_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gnr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notice_recipients') }}
ORDER BY gnr_code, valid_from
