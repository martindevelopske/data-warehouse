-- source: stg_tqc_direct_debit_header  pk: ddh_code
SELECT
  ddh_code,
  ddh_dd_code,
  ddh_clnt_code,
  ddh_clnt_bbr_code,
  ddh_bbr_bnk_code,
  ddh_clnt_sht_desc,
  ddh_clnt_name,
  ddh_clnt_bank_acc_no,
  ddh_bbr_branch_name,
  ddh_bbr_sht_desc,
  ddh_bbr_ref_code,
  ddh_tot_amt,
  ddh_status,
  ddh_receipted,
  ddh_fail_date,
  ddh_fail_updated_by,
  ddh_fail_update_date,
  ddh_fail_remarks,
  ddh_relaunch_date,
  ddh_relaunch_stop_date,
  ddh_relaunched_by,
  ddh_relaunch_stoped_by,
  ddh_initial_book_date,
  ddh_prev_ddh_code,
  ddh_acc_holder,
  ddh_amount,
  ddh_prod_code,
  ddh_ipol_code,
  ddh_deduction_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_direct_debit_header') }}
ORDER BY ddh_code, valid_from
