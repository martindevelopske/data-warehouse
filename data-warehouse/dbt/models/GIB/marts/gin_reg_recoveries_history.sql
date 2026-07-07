-- source: stg_gin_reg_recoveries  pk: grc_code
SELECT
  grc_code,
  grc_cmb_claim_no,
  grc_pol_policy_no,
  grc_insured,
  grc_client,
  grc_product,
  grc_risk,
  grc_loss_date,
  grc_risk_wef,
  grc_risk_wet,
  grc_loss_desc,
  grc_booked_by,
  grc_admit_liability,
  grc_insured_reg_no,
  grc_third_party_insurer,
  grc_third_party_reg_no,
  grc_third_party_cover_type,
  grc_created_by,
  grc_created_by_code,
  grc_created_on,
  grc_modified_by,
  grc_grc_modified_by_code,
  grc_modified_on,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reg_recoveries') }}
ORDER BY grc_code, valid_from
