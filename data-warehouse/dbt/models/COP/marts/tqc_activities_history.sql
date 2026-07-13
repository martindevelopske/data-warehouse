-- source: stg_tqc_activities  pk: act_code
SELECT
  act_code,
  act_acty_code,
  act_wef,
  act_wet,
  act_duration,
  act_subject,
  act_location,
  act_assigned_to,
  act_related_to,
  act_status_id,
  act_description,
  act_reminder,
  act_team,
  act_reminder_time,
  act_msgt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY act_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_activities') }}
ORDER BY act_code, valid_from
