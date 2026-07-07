-- source: stg_gin_commission_pymts170125  pk: cop_code
SELECT
  cop_code,
  cop_agn_code,
  cop_date,
  cop_comm_amt,
  cop_whdtax_amt,
  cop_ovride_comm_amt,
  cop_ovride_whdtax_amt,
  cop_agn_unit_mgr,
  cop_paid,
  cop_paid_chq_date,
  cop_paid_chq_no,
  cop_paid_vchr_no,
  cop_trans_no,
  cop_brn_code,
  cop_bru_code,
  cop_prepared_by,
  cop_authorized,
  cop_authorized_by,
  cop_authorize_date,
  cop_cr_mtran_no,
  cop_dr_mtran_no,
  cop_cr_ref_no,
  cop_dr_ref_no,
  cop_whtx_rate,
  cop_ref_no,
  cop_net_comm,
  cop_checked,
  cop_cur_code,
  cop_act_type,
  cop_scl_code,
  cop_ovride_whdtax_rate,
  cop_ovride_comm_rate,
  cop_copdt_code,
  cop_ptins_code,
  cop_withdrawn,
  cop_withdraw_date,
  cop_withdrawn_by,
  cop_vat_amt,
  cop_vat,
  cop_coppdt_code,
  cop_instant_automated_com,
  cop_comm_levy_amt,
  cop_type,
  cop_cleaned,
  cop_cur_rate,
  cop_parent_no,
  cop_comm_levy_rate,
  cop_retainer_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cop_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_commission_pymts170125') }}
ORDER BY cop_code, valid_from
