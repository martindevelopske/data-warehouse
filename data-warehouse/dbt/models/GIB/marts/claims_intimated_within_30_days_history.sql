-- source: stg_claims_intimated_within_30_days  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  cmb_pol_batch_no,
  rskrg_ipu_property_id,
  cmb_loss_date_time,
  pr_wef_dt,
  cmb_pol_policy_no,
  rskrg_pol_ren_endos_no,
  claims_intimated,
  date_diff,
  cmb_ipu_code,
  cmb_loss_desc,
  cmb_ipu_id,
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
FROM {{ ref('stg_claims_intimated_within_30_days') }}
ORDER BY cmb_claim_no, valid_from
