-- source: stg_gin_insured_coinsurers  pk: ic_code
SELECT
  ic_code,
  ic_pol_batch_no,
  ic_ipu_code,
  ic_coin_agn_code,
  ic_scl_code,
  ic_coin_perct,
  ic_coin_lead,
  ic_endos_diff_amt,
  ic_endos_commission,
  ic_coin_tot_endos_diff_amt,
  ic_coin_tot_comm_amt,
  ic_coin_prem,
  ic_coin_fee_rate,
  ic_coin_fee_amt,
  ic_coin_comm_rate,
  ic_coin_commission,
  ic_coin_whtx,
  ic_coin_vat_amt,
  ic_coin_mktr_com_amt,
  ic_coin_other_com_charges,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ic_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_insured_coinsurers') }}
ORDER BY ic_code, valid_from
