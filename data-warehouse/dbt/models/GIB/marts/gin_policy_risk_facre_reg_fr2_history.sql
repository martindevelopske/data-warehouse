-- source: stg_gin_policy_risk_facre_reg_fr2  pk: facrg_code
SELECT
  facrg_code,
  facrg_fc_code,
  facrg_pr_code,
  facrg_rskrg_code,
  facrg_agnt_agent_code,
  facrg_amount,
  facrg_wef,
  facrg_ipu_code,
  facrg_agent_sht_desc,
  facrg_rate,
  facrg_comm_rate,
  facrg_comm_amt,
  facrg_don_by,
  facrg_dc_no,
  facrg_prem_amt,
  facrg_pol_batch_no,
  facrg_uwyr,
  facrg_ggt_tran_no,
  facrg_tran_type,
  facrg_scl_code,
  facrg_amt_or_rate,
  facrg_prrd_code,
  facrg_auth_dt,
  facrg_wet,
  facrg_earthqke_prem,
  facrg_earthqke_comm_rate,
  facrg_earthqke_comm,
  facrg_net_less_eq_comm,
  facrg_net_less_eq_prem,
  facrg_facre_type,
  facrg_prem_diff_amt,
  facrg_remark,
  facrg_vat_amt,
  facrg_vat_rate,
  facrg_mngmnt_amt,
  facrg_rein_tax_amt,
  facrg_mngmnt_type,
  facrg_mngmnt_value,
  facrg_rein_tax_type,
  facrg_rein_tax_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY facrg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_risk_facre_reg_fr2') }}
ORDER BY facrg_code, valid_from
