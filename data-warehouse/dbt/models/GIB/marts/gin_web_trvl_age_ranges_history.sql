-- source: stg_gin_web_trvl_age_ranges  pk: wtar_code
SELECT
  wtar_code,
  wtar_name,
  wtar_alb_from,
  wtar_alb_to,
  wtar_label,
  wtar_order,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wtar_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_trvl_age_ranges') }}
ORDER BY wtar_code, valid_from
