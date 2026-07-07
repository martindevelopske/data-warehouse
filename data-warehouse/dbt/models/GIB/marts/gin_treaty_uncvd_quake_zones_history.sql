-- source: stg_gin_treaty_uncvd_quake_zones  pk: tuqz_code
SELECT
  tuqz_code,
  tuqz_ta_code,
  tuqz_ta_sht_desc,
  tuqz_as_code,
  tuqz_quz_code,
  tuqz_quza_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tuqz_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_uncvd_quake_zones') }}
ORDER BY tuqz_code, valid_from
