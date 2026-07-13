-- source: stg_cal_events  pk: cal_id
SELECT
  cal_id,
  cal_summary,
  cal_start_time,
  cal_end_time,
  cal_is_all_day_event,
  cal_location,
  cal_description,
  cal_category_id,
  cal_priority,
  cal_community_id,
  cal_parent_event_id,
  cal_is_recurring,
  cal_opt_attribute,
  cal_opt_attribute1,
  cal_opt_attribute2,
  cal_create_date,
  cal_last_update_date,
  cal_create_user_name,
  cal_last_update_user_name,
  cal_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cal_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_cal_events') }}
ORDER BY cal_id, valid_from
