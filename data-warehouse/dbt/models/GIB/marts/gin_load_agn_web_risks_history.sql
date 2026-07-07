-- source: stg_gin_load_agn_web_risks  pk: awrl_ipu_code
SELECT
  awrl_ipu_code,
  awrl_clnt_name,
  awrl_clnt_other_names,
  awrl_clnt_id_reg_no,
  awrl_clnt_pin,
  awrl_clnt_dob,
  awrl_clnt_sms_tel,
  awrl_clnt_type,
  awrl_pol_batch_no,
  awrl_pol_policy_no,
  awrl_cur_symbol,
  awrl_property_id,
  awrl_item_desc,
  awrl_wef,
  awrl_wet,
  awrl_value,
  awrl_endos_diff_amt,
  awrl_comm_rate,
  awrl_comm_endos_diff_amt,
  awrl_prp_code,
  awrl_sec_scl_code,
  awrl_covt_sht_desc,
  awrl_pol_ren_endos_no,
  awrl_prev_ipu_code,
  awrl_ins_pol_policy_no,
  ins_clnt_sht_desc,
  comments1,
  comments2,
  risk_noteno,
  awrl_prev_lapsed_policy_no,
  awrl_tran_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awrl_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_load_agn_web_risks') }}
ORDER BY awrl_ipu_code, valid_from
