-- source: stg_tqc_dashboards  pk: dashboard_code
SELECT
  dashboard_code,
  dashboard_name,
  dashboard_created_by,
  dashboard_created_date,
  dashboard_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dashboard_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dashboards') }}
ORDER BY dashboard_code, valid_from
