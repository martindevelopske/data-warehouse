-- source: stg_tex_claims  pk: clm_code
SELECT
  clm_code,
  clm_agent_code,
  clm_authorised,
  clm_booked_date,
  clm_cause_of_loss,
  clm_claim_date,
  clm_claim_no,
  clm_claim_status,
  cmb_insured_code,
  clm_cur_symbol,
  clm_cur_code,
  clm_location,
  clm_loss_date_time,
  clm_loss_desc,
  clm_pol_code,
  clm_pol_policy_no,
  clm_ipu_code,
  clm_rejected,
  clm_claim_remarks,
  clm_risk_id,
  clm_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_claims') }}
ORDER BY clm_code, valid_from
