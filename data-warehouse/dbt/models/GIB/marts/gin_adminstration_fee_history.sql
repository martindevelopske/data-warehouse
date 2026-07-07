-- source: stg_gin_adminstration_fee  pk: adf_code
SELECT
  adf_code,
  adf_policy_applicable,
  adf_pol_policy_no,
  adf_wef,
  adf_wet,
  adf_amount,
  adf_whtx_amt,
  adf_net_amount,
  adf_paid,
  adf_remarks,
  adf_date,
  adf_prepared_by,
  adf_clnt_code,
  adf_whtx_rate,
  adf_authorised,
  adf_auth_by,
  adf_ref_no,
  adf_payment_date,
  adf_disc_rate,
  adf_tran_type,
  adf_ggt_trans_no,
  adf_current_status,
  adf_prev_adf_code,
  adf_exch_rate_fixed,
  adf_cur_symbol,
  adf_cur_rate,
  adf_cur_code,
  adf_clna_code,
  adf_brn_code,
  adf_brn_sht_desc,
  adf_type,
  adf_transaction_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY adf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_adminstration_fee') }}
ORDER BY adf_code, valid_from
