-- source: stg_gin_clm_causes  pk: clmc_code
SELECT
  clmc_code,
  clmc_desc,
  clmc_cla_code,
  clmc_cas_code,
  clmc_cas_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clmc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_causes') }}
ORDER BY clmc_code, valid_from
