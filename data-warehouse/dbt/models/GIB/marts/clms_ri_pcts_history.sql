-- source: stg_clms_ri_pcts  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  cmb_comp_retention_rate,
  trts,
  facre,
  tot,
  cmb_claim_status,
  claims_no_aims,
  ret_per,
  kre_per,
  quota_per,
  surplus_per,
  facult_per,
  total_per,
  loaded,
  secsup_per,
  remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_clms_ri_pcts') }}
ORDER BY cmb_claim_no, valid_from
