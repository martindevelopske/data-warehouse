-- source: stg_gin_clm_pymnt_tax_vouchers  pk: cptv_code
SELECT
  cptv_code,
  cptv_whtx_amount,
  cptv_vat_amount,
  cptv_apco_cor_code,
  cptv_cur_code,
  cptv_payee,
  cptv_date,
  cptv_authorised,
  cptv_authorised_by,
  cptv_authorised_date,
  cptv_checked,
  cptv_claim_fee_amount,
  cptv_scl_code,
  cptv_clm_net_fee_amount,
  cptv_clm_gross_fee_amount,
  cptv_quota_amount,
  cptv_fstsup_amount,
  cptv_secsup_amount,
  cptv_facre_amount,
  cptv_pool_amount,
  cptv_mand_amount,
  cptv_rein_amount,
  cptv_withdrawn,
  cptv_withdrawn_by,
  cptv_withdrawn_date,
  cptv_cheque_no,
  cptv_cheque_date,
  cptv_chq_update_by,
  cptv_chq_update_date,
  cptv_chq_amt,
  cptv_exciseduty_amount,
  cptv_vattowhold_amount,
  cptv_ggt_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cptv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_pymnt_tax_vouchers') }}
ORDER BY cptv_code, valid_from
