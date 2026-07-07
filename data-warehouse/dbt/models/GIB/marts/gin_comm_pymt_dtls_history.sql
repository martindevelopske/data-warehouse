-- source: stg_gin_comm_pymt_dtls  pk: copdt_code
SELECT
  copdt_code,
  copdt_agn_code,
  copdt_date,
  copdt_comm_amt,
  copdt_agn_unit_mgr,
  copdt_paid,
  copdt_paid_chq_date,
  copdt_paid_chq_no,
  copdt_paid_vchr_no,
  copdt_trans_no,
  copdt_brn_code,
  copdt_prepared_by,
  copdt_authorized,
  copdt_authorized_by,
  copdt_authorize_date,
  copdt_bru_code,
  copdt_whdtax_amt,
  copdt_prem_tax_amt,
  copdt_drcr,
  copdt_net_comm,
  copdt_ovride_comm_amt,
  copdt_ovride_whdtax_amt,
  copdt_payee,
  copdt_cur_code,
  copdt_scl_code,
  copdt_act_type,
  copdt_agn_con_code,
  copdt_chq_amt,
  copdt_cleaned,
  copdt_cleaning_date,
  copdt_chq_status,
  copdt_check,
  copdt_ovride_net_amt,
  copdt_payable_net_comm,
  copdt_deductible_amt,
  copdt_deduct_mtran_no,
  copdt_cpm_code,
  copdt_instant_automated_com,
  copdt_vat_amt,
  copdt_comm_levy_amt,
  copdt_cpm_code1,
  copdt_fail_reason,
  copdt_cur_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY copdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_comm_pymt_dtls') }}
ORDER BY copdt_code, valid_from
