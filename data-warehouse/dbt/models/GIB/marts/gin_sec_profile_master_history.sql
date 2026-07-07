-- source: stg_gin_sec_profile_master  pk: sprofm_code
SELECT
  sprofm_code,
  sprofm_scl_code,
  sprofm_sec_sht_desc,
  sprofm_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprofm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sec_profile_master') }}
ORDER BY sprofm_code, valid_from
