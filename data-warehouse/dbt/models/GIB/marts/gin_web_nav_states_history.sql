-- source: stg_gin_web_nav_states  pk: nav_state_code
SELECT
  nav_state_code,
  quot_code,
  state_url,
  visit_timestamp,
  navigation_data,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY nav_state_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_nav_states') }}
ORDER BY nav_state_code, valid_from
