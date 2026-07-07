-- source: stg_gin_facre_in_dtls  pk: fid_code
SELECT
  fid_code,
  fid_pol_policy_no,
  fid_pol_ren_endos_no,
  fid_pol_batch_no,
  fid_agnt_agent_code,
  fid_agnt_sht_desc,
  fid_prp_code,
  fid_sum_insured,
  fid_gross_rate,
  fid_cede_comp_first_prem,
  fid_cede_comp_terms,
  fid_rein_terms,
  fid_cede_comp_gross_ret,
  fid_cede_comp_rein_amt,
  fid_amt_perc_sum_insured,
  fid_wef,
  fid_wet,
  fid_cede_comp_policy_no,
  fid_cede_comp_term_frm,
  fid_cede_comp_term_to,
  fid_cede_company_ren_prem,
  fid_reins_term_to,
  fid_cede_sign_dt,
  fid_primary_broker,
  fid_rein_terms_from,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fid_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_facre_in_dtls') }}
ORDER BY fid_code, valid_from
