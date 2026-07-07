-- source: stg_gin_travel_countries  pk: gtc_quot_no
SELECT
  gtc_quot_no,
  gtc_coutry_from,
  gtc_country_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtc_quot_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_travel_countries') }}
ORDER BY gtc_quot_no, valid_from
