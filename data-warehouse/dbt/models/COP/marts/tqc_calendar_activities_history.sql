-- source: stg_tqc_calendar_activities  pk: cala_code
SELECT
  cala_code,
  cala_location,
  cala_title,
  cala_startadddays,
  cala_starthour,
  cala_startmin,
  cala_endadddays,
  cala_endaddhours,
  cala_endaddmin,
  cala_user,
  cala_create_date,
  cala_memo,
  cala_end_date,
  cala_start_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cala_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_calendar_activities') }}
ORDER BY cala_code, valid_from
