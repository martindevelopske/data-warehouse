-- source: stg_gin_vat_payments  pk: vap_code
SELECT
  vap_code,
  vap_agn_code,
  vap_date,
  vap_vat_amt,
  vap_paid,
  vap_paid_chq_date,
  vap_paid_chq_no,
  vap_paid_vchr_no,
  vap_trans_no,
  vap_brn_code,
  vap_bru_code,
  vap_prepared_by,
  vap_authorized,
  vap_authorized_by,
  vap_authorize_date,
  vap_cr_mtran_no,
  vap_dr_mtran_no,
  vap_cr_ref_no,
  vap_dr_ref_no,
  vap_checked,
  vap_cur_code,
  vap_act_type,
  vap_scl_code,
  vap_vapdt_code,
  vap_withdrawn_by,
  vap_withdraw_date,
  vap_withdrawn,
  vap_tax_type,
  vat_comm_amt,
  vap_prem_amt,
  vap_dt_from,
  vap_date_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vap_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vat_payments') }}
ORDER BY vap_code, valid_from
