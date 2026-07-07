-- source: stg_gin_master_pol_misc_fees  pk: mpofe_code
SELECT
  mpofe_code,
  mpofe_mfee_code,
  mpofe_amount,
  mpofe_date,
  mpofe_payable,
  mpofe_prepare_by,
  mpofe_authorized,
  mpofe_authorised_date,
  mpofe_authorised_by,
  mpofe_remarks,
  mpofe_ggt_trans_no,
  mpofe_chq_status,
  mpofe_vlt_code,
  mpofe_cor_code,
  mpofe_cur_code,
  mpofe_cur_symbol,
  mpofe_payee,
  mpofe_inv_no,
  mpofe_vat_amount,
  mpofe_wht_amount,
  mpofe_location_code,
  mpofe_unit_code,
  mpofe_pdl_code,
  mpofe_vattowithhold_amnt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpofe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_master_pol_misc_fees') }}
ORDER BY mpofe_code, valid_from
