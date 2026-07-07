-- source: stg_gin_clm_ri  pk: claim_no
SELECT
  claim_no,
  comp_ret,
  treaty_rate,
  facc_rate,
  total_ri,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_ri') }}
ORDER BY claim_no, valid_from
