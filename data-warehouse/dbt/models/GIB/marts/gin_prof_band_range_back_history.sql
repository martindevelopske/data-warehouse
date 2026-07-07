-- source: stg_gin_prof_band_range_back  pk: rng_from
SELECT
  rng_from,
  rng_to,
  rng_prof_id,
  rng_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rng_from ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prof_band_range_back') }}
ORDER BY rng_from, valid_from
