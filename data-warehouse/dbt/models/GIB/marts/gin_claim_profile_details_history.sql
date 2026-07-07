-- source: stg_gin_claim_profile_details  pk: cprofd_row_num
SELECT
  cprofd_row_num,
  cprofd_cprofm_code,
  cprofd_range_from,
  cprofd_range_to,
  cprofd_claim_reserve,
  cprofd_no_of_claims,
  cprofd_outstanding_reserve,
  cprofd_fstsup,
  cprofd_secsup,
  cprofd_facre,
  cprofd_qouta_share,
  cprofd_mand_share,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cprofd_row_num ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_profile_details') }}
ORDER BY cprofd_row_num, valid_from
