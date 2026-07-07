-- source: stg_gin_clm_pymnt_details  pk: cpdt_code
SELECT
  cpdt_code,
  cpdt_cpv_voucher_no,
  cpdt_cpdi_code,
  cpdt_desc,
  cpdt_vatable,
  cpdt_whtx,
  cpdt_amount,
  cpdt_whtx_rate,
  cpdt_vat_rate,
  cpdt_whtx_amnt,
  cpdt_vat_amnt,
  cpdt_amnt_incl_vat,
  cpdt_payable,
  cpdt_coin_tot_amount,
  cpdt_coin_tot_whtx_amount,
  cpdt_coin_tot_vat_amount,
  cpdt_bcur_amount,
  cpdt_whtx_amnt_bcur,
  cpdt_vat_amnt_bcur,
  cpdt_coin_tot_amt_bcur,
  cpdt_coin_tot_whtx_amt_bcur,
  cpdt_coin_tot_vat_amt_bcur,
  cpdt_payable_bcur,
  cpdt_vat_inclusive,
  cpdt_bcur_amnt_incl_vat,
  cpdt_amnt_incl_vat_bk,
  cpdt_consolidated,
  cpdt_exciseduty,
  cpdt_exciseduty_amnt,
  cpdt_exciseduty_bcur,
  cpdt_exciseduty_rate,
  cpdt_vattowithhold_amnt,
  cpdt_vattowithhold_rate,
  cpdt_coin_tot_vattowhld_amnt,
  cpdt_bcur_vattowithhold_amnt,
  cpdt_coin_tot_excisedut_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_pymnt_details') }}
ORDER BY cpdt_code, valid_from
