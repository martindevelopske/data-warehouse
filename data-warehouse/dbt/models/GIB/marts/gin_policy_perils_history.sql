-- source: stg_gin_policy_perils  pk: gpp_code
SELECT
  gpp_code,
  gpp_per_sht_desc,
  gpp_per_code,
  gpp_pol_batch_no,
  gpp_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_perils') }}
ORDER BY gpp_code, valid_from
