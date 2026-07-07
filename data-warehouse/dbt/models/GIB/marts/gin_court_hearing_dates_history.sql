-- source: stg_gin_court_hearing_dates  pk: gchd_code
SELECT
  gchd_code,
  gchd_gcc_code,
  gchd_date,
  gchd_hearing_date,
  gchd_remarks,
  gchd_status,
  gchd_court_room_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gchd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_hearing_dates') }}
ORDER BY gchd_code, valid_from
