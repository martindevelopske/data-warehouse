-- source: stg_gin_prof_band_grp  pk: pro_rng_id
SELECT
  pro_rng_id,
  pro_rng_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pro_rng_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prof_band_grp') }}
ORDER BY pro_rng_id, valid_from
