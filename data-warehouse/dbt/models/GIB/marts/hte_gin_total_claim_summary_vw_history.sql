-- source: stg_hte_gin_total_claim_summary_vw  pk: rn_
SELECT
  rn_,
  cmb_pol_batch_no,
  cmb_prp_code,
  net_paid,
  ost_reserve,
  recoveries,
  salvages,
  total_payments,
  total_reserve,
  claim_no,
  cmb_pol_client_policy_no,
  cmb_pol_ren_endos_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_total_claim_summary_vw') }}
ORDER BY rn_, valid_from
