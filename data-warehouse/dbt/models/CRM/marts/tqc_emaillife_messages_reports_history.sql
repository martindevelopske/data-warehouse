-- source: stg_tqc_emaillife_messages_reports  pk: rep_msg_code
SELECT
  rep_msg_code,
  rep_email_code,
  rep_rpt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rep_msg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_emaillife_messages_reports') }}
ORDER BY rep_msg_code, valid_from
