-- source: stg_gin_catastrophes  pk: cat_code
SELECT
  cat_code,
  cat_sht_desc,
  cat_desc,
  cat_cause,
  cat_date,
  cat_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cat_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_catastrophes') }}
ORDER BY cat_code, valid_from
