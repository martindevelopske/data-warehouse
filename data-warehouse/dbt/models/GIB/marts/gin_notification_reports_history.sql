-- source: stg_gin_notification_reports  pk: not_rpt_code
SELECT
  not_rpt_code,
  not_rpt_name,
  not_rpt_desc,
  not_rpt_doc_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY not_rpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_notification_reports') }}
ORDER BY not_rpt_code, valid_from
