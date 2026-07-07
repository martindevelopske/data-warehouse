-- source: stg_gin_voucher_details  pk: voud_code
SELECT
  voud_code,
  voud_cpv_voucher_no,
  voud_per_code,
  voud_reg_clmt_code,
  voud_amt,
  voud_per_pt_sht_desc,
  voud_type,
  voud_per_desc,
  voud_claimant_type,
  voud_reg_cld_code,
  voud_coin_tot_amt,
  voud_amt_bcur,
  voud_coin_tot_amt_bcur,
  voud_rein_amt,
  voud_excess_allowed,
  voud_excess_amt,
  voud_excess_amt_bcur,
  voud_rein_amt_bcur,
  voud_salv_amt,
  voud_salv_amt_bcur,
  voud_clmp_code,
  voud_novice_excess_amt,
  voud_cil,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY voud_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_voucher_details') }}
ORDER BY voud_code, valid_from
