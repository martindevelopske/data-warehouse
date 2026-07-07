-- source: stg_outstanding_policies  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  cmb_pol_batch_no,
  cmb_pol_ren_endos_no,
  cmb_prp_code,
  cmb_agnt_agent_code,
  cmb_brn_code,
  claim_paid,
  transaction_balance,
  cmb_ipu_code,
  cmb_loss_desc,
  cmb_loss_date_time,
  cmb_ipu_id,
  cmb_pol_policy_no,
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
FROM {{ ref('stg_outstanding_policies') }}
ORDER BY cmb_claim_no, valid_from
