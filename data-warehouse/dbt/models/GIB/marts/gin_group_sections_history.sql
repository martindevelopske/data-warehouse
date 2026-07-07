-- source: stg_gin_group_sections  pk: gs_code
SELECT
  gs_code,
  gs_name,
  gs_wprodc_code,
  is_group_type,
  gs_plan_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_group_sections') }}
ORDER BY gs_code, valid_from
