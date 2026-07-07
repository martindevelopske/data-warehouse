-- source: stg_gin_pol_other_charges  pk: pchg_code
SELECT
  pchg_code,
  pchg_risk_applicable,
  pchg_pol_batch_no,
  pchg_date,
  pchg_amount,
  pchg_whtx_amt,
  pchg_net_amount,
  pchg_paid,
  pchg_remarks,
  pchg_prepared_by,
  pchg_agn_code,
  pchg_clnt_code,
  pchg_whtx_rate,
  pchg_authorised,
  pchg_auth_by,
  pchg_ref_no,
  pchg_payment_date,
  pchg_trnt_code,
  pchg_cur_code,
  pchg_brn_code,
  pchg_prev_pchg_code,
  pchg_tran_type,
  pchg_ggt_trans_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pchg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_other_charges') }}
ORDER BY pchg_code, valid_from
