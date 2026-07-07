-- source: stg_gin_comm_pymt_prepd_dtls  pk: coppdt_code
SELECT
  coppdt_code,
  coppdt_agn_code,
  coppdt_date,
  coppdt_comm_amt,
  coppdt_agn_unit_mgr,
  coppdt_paid,
  coppdt_paid_chq_date,
  coppdt_paid_chq_no,
  coppdt_paid_vchr_no,
  coppdt_brn_code,
  coppdt_prepared_by,
  coppdt_authorized,
  coppdt_authorized_by,
  coppdt_authorize_date,
  coppdt_bru_code,
  coppdt_whdtax_amt,
  coppdt_prem_tax_amt,
  coppdt_drcr,
  coppdt_net_comm,
  coppdt_ovride_comm_amt,
  coppdt_ovride_whdtax_amt,
  coppdt_payee,
  coppdt_cur_code,
  coppdt_scl_code,
  coppdt_act_type,
  coppdt_agn_con_code,
  coppdt_chq_amt,
  coppdt_cleaned,
  coppdt_cleaning_date,
  coppdt_chq_status,
  coppdt_check,
  coppdt_ovride_net_amt,
  coppdt_cpm_code,
  coppdt_payable_net_comm,
  coppdt_deductible_amt,
  coppdt_deduct_mtran_no,
  coppdt_copdt_code,
  coppdt_tran_no,
  coppdt_instant_automated_com,
  coppdt_vat_amt,
  coppdt_comm_levy_amt,
  coppdt_trnt_code,
  coppdt_cur_rate,
  coppdt_bank_acc,
  coppdt_bbr_code,
  coppdt_bank_updated_by,
  coppdt_retainer_amount,
  coppdt_comm_levy_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY coppdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_comm_pymt_prepd_dtls') }}
ORDER BY coppdt_code, valid_from
