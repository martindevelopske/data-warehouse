-- source: stg_gin_issues_log  pk: ilog_code
SELECT
  ilog_code,
  ilog_ist_code,
  ilog_user,
  ilog_status,
  ilog_date,
  ilog_remark,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ilog_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_issues_log') }}
ORDER BY ilog_code, valid_from
