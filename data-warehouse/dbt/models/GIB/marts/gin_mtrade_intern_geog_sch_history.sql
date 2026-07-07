-- source: stg_gin_mtrade_intern_geog_sch  pk: mig_code
SELECT
  mig_code,
  mig_ipu_code,
  mig_geog_limit,
  mig_legislation,
  mig_garage_capac,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mig_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mtrade_intern_geog_sch') }}
ORDER BY mig_code, valid_from
