-- source: stg_tqc_direct_debit_detail  pk: ddd_code
SELECT
  ddd_code,
  ddd_ddh_code,
  ddd_dd_code,
  ddd_sys_code,
  ddd_pol_code,
  ddd_pol_prp_code,
  ddd_pol_proposal_no,
  ddd_pol_policy_no,
  ddd_other_identifier,
  ddd_amount,
  ddd_remarks,
  ddd_start_dt,
  ddd_stop_date,
  ddd_status,
  ddd_fail_date,
  ddd_receipted,
  ddd_fail_updated_by,
  ddd_fail_update_date,
  ddd_ppr_code,
  ddd_pol_type,
  ddd_receipted_by,
  ddd_receipt_no,
  ddd_receipt_date,
  ddd_receipted_date,
  ddd_fail_remarks,
  ddd_relaunch_date,
  ddd_relaunch_stop_date,
  ddd_relaunched_by,
  ddd_relaunch_stoped_by,
  ddd_type,
  ddd_pol_freq_pymnt,
  ddd_prem_due_date,
  ddd_ref,
  ddd_bnk_updated_amt,
  ddd_rec_no,
  ddd_bank_amount,
  ddd_org_ref_no,
  ddd_ipol_code,
  ddd_prod_code,
  ddd_deduction_date,
  ddd_upload_batch,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit_detail') }}
ORDER BY ddd_code, valid_from
