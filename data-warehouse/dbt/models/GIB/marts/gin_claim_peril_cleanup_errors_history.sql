-- source: stg_gin_claim_peril_cleanup_errors  pk: cppp_clm_no
SELECT
  cppp_clm_no,
  cppp_per_sht_desc,
  cppp_old_per_code,
  cppp_new_per_code,
  cppp_error,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cppp_clm_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_peril_cleanup_errors') }}
ORDER BY cppp_clm_no, valid_from
