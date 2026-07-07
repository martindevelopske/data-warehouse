-- source: stg_qrtz_cron_triggers_b  pk: qct_code
SELECT
  qct_code,
  qct_qt_code,
  qct_cron_expression,
  qct_time_zone,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qrtz_cron_triggers_b') }}
ORDER BY qct_code, valid_from
