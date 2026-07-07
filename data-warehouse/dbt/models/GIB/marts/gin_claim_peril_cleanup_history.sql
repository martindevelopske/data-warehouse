-- source: stg_gin_claim_peril_cleanup  pk: cp_clm_no
SELECT
  cp_clm_no,
  cp_per_type,
  cp_per_peril_type,
  cp_old_per_code,
  cp_new_per_code,
  cp_old_per_desc,
  cp_new_per_desc,
  cp_class,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cp_clm_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_peril_cleanup') }}
ORDER BY cp_clm_no, valid_from
