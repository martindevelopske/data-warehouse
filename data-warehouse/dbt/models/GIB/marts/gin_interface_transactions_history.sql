-- source: stg_gin_interface_transactions  pk: git_code
SELECT
  git_code,
  git_itb_code,
  git_doc_ref,
  git_trans_no,
  git_pol_policy_no,
  git_cmb_claim_no,
  git_pro_code,
  git_pol_batch_no,
  git_pro_sht_desc,
  git_btr_trans_code,
  git_done_by,
  git_done_date,
  git_client_policy_number,
  git_uw_clm_tran,
  git_trans_date,
  git_posted,
  git_posted_by,
  git_posted_date,
  git_old_tran_no,
  git_effective_date,
  git_risk_grp_code,
  git_sch_status,
  git_sch_auth_by,
  git_sch_status_dt,
  git_edp_checked,
  git_edp_checked_by,
  git_edp_check_dt,
  git_other_sys_ref,
  git_rcc_code,
  git_mail_code,
  git_edp_batch_no,
  git_status,
  git_incs_code,
  git_xas_code,
  git_pol_canc_by,
  git_rrc_rct_no,
  git_clm_ref_no,
  git_rein_edt_reason,
  git_cur_code,
  git_inv_no,
  git_inv_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY git_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_interface_transactions') }}
ORDER BY git_code, valid_from
