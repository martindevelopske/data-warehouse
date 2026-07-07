-- source: stg_gin_workmen_tariffs  pk: wt_code
SELECT
  wt_code,
  wt_category,
  wt_limit,
  wt_desc,
  wt_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_workmen_tariffs') }}
ORDER BY wt_code, valid_from
