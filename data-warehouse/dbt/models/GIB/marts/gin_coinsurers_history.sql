-- source: stg_gin_coinsurers  pk: coin_agnt_agent_code
SELECT
  coin_agnt_agent_code,
  coin_agnt_sht_desc,
  coin_gl_code,
  coin_lead,
  coin_perct,
  coin_prem,
  coin_alp_proposal_no,
  coin_pol_policy_no,
  coin_pol_ren_endos_no,
  coin_pol_batch_no,
  coin_fee_rate,
  coin_fee_amt,
  coin_prem_tax,
  coin_duties,
  coin_si,
  coin_annual_prem,
  coin_fee_type,
  coin_force_sf_compute,
  coin_coinsurers_polno,
  coin_commission,
  coin_whtx,
  coin_dr_cr_no,
  coin_aga_code,
  coin_aga_sht_desc,
  coin_com_disc_amt,
  coin_vat_amt,
  coin_optional_comm,
  coin_comm_rate,
  coin_other_client_deductibles,
  coin_premium_tax,
  coin_comm_type,
  coin_fac_cession,
  coin_fac_pc,
  coin_policy_no,
  coin_excise_duty,
  coin_naicom_id,
  coin_survey_comm_amnt,
  coin_survey_track_rate,
  coin_survey_track_type,
  coin_appointed_by_insurer,
  coin_other_com_charges,
  coin_polno_exist,
  coin_mktr_com_amt,
  coin_comm_levy_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coin_agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_coinsurers') }}
ORDER BY coin_agnt_agent_code, valid_from
