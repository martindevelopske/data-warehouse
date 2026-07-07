-- source: stg_aki_claims_values_tb  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  cmb_pol_policy_no,
  loss_type,
  recovered,
  recovery_step,
  write_off,
  salvage_retained,
  gross_reserve,
  initial_reserve,
  est_date,
  claim_payments,
  current_reserve,
  recoveries,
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
FROM {{ ref('stg_aki_claims_values_tb') }}
ORDER BY cmb_claim_no, valid_from
