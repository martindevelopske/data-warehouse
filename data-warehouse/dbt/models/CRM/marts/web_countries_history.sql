-- source: stg_web_countries  pk: id
SELECT
  id,
  iso,
  name,
  nicename,
  iso3,
  numcode,
  phonecode,
  schengen,
  fetched_from_aims,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_web_countries') }}
ORDER BY id, valid_from
