-- source: stg_gin_class_reporting_groups  pk: crg_code
SELECT
  crg_code,
  crg_desc,
  crg_app_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_reporting_groups') }}
ORDER BY crg_code, valid_from
