-- source: stg_print_stats  pk: year
SELECT
  year,
  month,
  usercd,
  user_name,
  printer,
  use_type,
  wh_pages,
  cl_pages,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY year ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_print_stats') }}
ORDER BY year, valid_from
