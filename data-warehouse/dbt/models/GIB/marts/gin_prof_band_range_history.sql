-- source: stg_gin_prof_band_range  pk: rng_code
SELECT
  rng_code,
  rng_from,
  rng_to,
  rng_prof_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rng_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prof_band_range') }}
ORDER BY rng_code, valid_from
