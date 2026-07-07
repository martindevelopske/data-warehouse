-- source: stg_qrtz_fired_triggers_b  pk: qft_code
SELECT
  qft_code,
  qft_fired_time,
  qft_state,
  qft_requests_recovery,
  qft_qt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qft_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qrtz_fired_triggers_b') }}
ORDER BY qft_code, valid_from
