-- source: stg_gin_penalties  pk: pnt_code
SELECT
  pnt_code,
  pnt_sht_desc,
  pnt_desc,
  pnt_wef,
  pnt_wet,
  pnt_appl_lvl,
  pnt_per_code,
  pnt_rate_desc,
  pnt_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_penalties') }}
ORDER BY pnt_code, valid_from
