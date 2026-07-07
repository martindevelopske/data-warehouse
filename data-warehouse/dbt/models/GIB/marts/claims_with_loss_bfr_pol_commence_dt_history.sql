-- source: stg_claims_with_loss_bfr_pol_commence_dt  pk: cmb_claim_no
SELECT
  cmb_claim_no,
  rskrg_pol_policy_no,
  rskrg_pol_ren_endos_no,
  rskrg_ipu_code,
  rskrg_wef_dt,
  cmb_loss_date_time,
  scl_desc,
  brn_name,
  agn_name,
  client_full_names,
  date_diff,
  cmb_ipu_code,
  cmb_loss_desc,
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
FROM {{ ref('stg_claims_with_loss_bfr_pol_commence_dt') }}
ORDER BY cmb_claim_no, valid_from
