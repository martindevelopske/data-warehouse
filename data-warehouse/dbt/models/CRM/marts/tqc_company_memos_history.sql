-- source: stg_tqc_company_memos  pk: comem_code
SELECT
  comem_code,
  comem_sys_code,
  comem_desc,
  comem_date,
  comem_cmb_claim_no,
  comem_subject,
  comem_reg_clmt_code,
  comem_address,
  comem_comments,
  comem_pol_policy_no,
  comem_appl_lvl,
  comem_done_by,
  comem_authorized,
  comem_your_ref,
  comem_addressee,
  comem_signatory,
  comem_cc_list,
  comem_mtyp_code,
  comem_pol_ren_endos_no,
  comem_brn_code,
  comem_prepared_by,
  comem_corr_code,
  comem_ref,
  comem_pol_batch_no,
  comem_authorized_date,
  comem_file_no,
  comem_authorized_by,
  comem_sign_rank,
  comem_insured,
  comem_rpt_type,
  comem_addressee_type,
  comem_edits,
  comem_reminders,
  comem_prp_code,
  comem_status,
  comem_cancel_date,
  comem_cancel_by,
  comem_codetown,
  comem_pro_desc,
  comem_court_case_no,
  comem_gcc_code,
  comem_quot_code,
  comem_quot_no,
  comem_email_addr,
  comem_issued,
  comem_mail_content,
  comem_case_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY comem_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_company_memos') }}
ORDER BY comem_code, valid_from
