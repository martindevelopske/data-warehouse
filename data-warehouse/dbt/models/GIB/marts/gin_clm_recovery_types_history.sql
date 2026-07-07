-- source: stg_gin_clm_recovery_types  pk: crt_code
SELECT
  crt_code,
  crt_sht_desc,
  crt_name,
  crt_desc,
  crt_third_party,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_recovery_types') }}
ORDER BY crt_code, valid_from
