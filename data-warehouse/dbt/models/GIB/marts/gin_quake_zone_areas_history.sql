-- source: stg_gin_quake_zone_areas  pk: quza_code
SELECT
  quza_code,
  quza_sht_desc,
  quza_name,
  quza_quz_code,
  quza_twn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quza_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quake_zone_areas') }}
ORDER BY quza_code, valid_from
