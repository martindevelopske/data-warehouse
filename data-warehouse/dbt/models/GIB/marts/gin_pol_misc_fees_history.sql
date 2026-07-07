-- source: stg_gin_pol_misc_fees  pk: pofe_code
SELECT
  pofe_code,
  pofe_mfee_code,
  pofe_pol_policy_no,
  pofe_pol_ren_endos_no,
  pofe_pol_batch_no,
  pofe_amount,
  pofe_date,
  pofe_payable,
  pofe_policy_type,
  pofe_coinsurance,
  pofe_prepare_by,
  pofe_authorized,
  pofe_authorised_date,
  pofe_authorised_by,
  pofe_payee,
  pofe_cor_code,
  pofe_coin_perct,
  pofe_cur_code,
  pofe_cur_symbol,
  pofe_remarks,
  pofe_coin_lead,
  pofe_pay_own,
  pofe_pro_code,
  pofe_prp_code,
  pofe_inv_no,
  pofe_ggt_trans_no,
  pofe_chq_status,
  pofe_vlt_code,
  pofe_mpofe_code,
  pofe_vat_amt,
  pofe_whtx_amt,
  pofe_vat_amount,
  pofe_mod_level,
  pofe_vattowithhold_amnt,
  pofe_payment_mode,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pofe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_misc_fees') }}
ORDER BY pofe_code, valid_from
