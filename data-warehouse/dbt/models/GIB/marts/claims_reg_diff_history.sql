-- source: stg_claims_reg_diff  pk: clm_no
SELECT
  clm_no,
  yr_miss,
  uw_yr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clm_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claims_reg_diff') }}
ORDER BY clm_no, valid_from
