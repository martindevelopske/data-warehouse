-- source: stg_gin_web_packaging  pk: code
SELECT
  code,
  trans_code,
  description,
  sht_desc,
  loading_factor,
  loading_application,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_packaging') }}
ORDER BY code, valid_from
