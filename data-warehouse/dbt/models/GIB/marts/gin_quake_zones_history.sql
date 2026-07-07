-- source: stg_gin_quake_zones  pk: quz_code
SELECT
  quz_code,
  quz_sht_desc,
  quz_name,
  quz_areas_covered,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quz_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quake_zones') }}
ORDER BY quz_code, valid_from
