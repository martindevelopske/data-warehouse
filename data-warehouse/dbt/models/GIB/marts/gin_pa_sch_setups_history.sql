-- source: stg_gin_pa_sch_setups  pk: pss_code
SELECT
  pss_code,
  pss_scl_code,
  pss_benefit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pss_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pa_sch_setups') }}
ORDER BY pss_code, valid_from
