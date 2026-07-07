-- source: stg_load_sheet1koiljun26  pk: orient_current_polic
SELECT
  orient_current_polic,
  orient_current_class,
  orient_current_clien,
  orient_details,
  orient_current_agenc,
  orient_from,
  orient_to,
  orient_renewal,
  orient_stamp,
  orient_training_levy,
  orient_phcf,
  orient_sum_insured,
  orient_premium,
  orient_name_of_insur,
  orient_status,
  orient_new_branch_co,
  orient_new_class_cod,
  orient_new_policy_nu,
  orient_new_agency_co,
  a_pol_agnt_agent_code,
  a_agnt_sht_desc,
  load,
  load_remarks,
  a_pol_brn_code,
  a_pol_brn_sht_desc,
  a_pol_pro_code,
  a_pro_sht_desc,
  a_pol_prp_code,
  a_pol_prp_sht_desc,
  uwcalc,
  poltype,
  loaded,
  pol_cur_code,
  pol_cur_symbol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY orient_current_polic ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_sheet1koiljun26') }}
ORDER BY orient_current_polic, valid_from
