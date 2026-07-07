-- source: stg_gin_clm_coin_payments  pk: ccop_code
SELECT
  ccop_code,
  ccop_cmb_claim_no,
  ccop_agnt_agent_code,
  ccop_cpv_voucher_no,
  ccop_agent_sht_desc,
  ccop_amount,
  ccop_rate,
  ccop_ggt_trans_no,
  ccop_amount_bcur,
  ccop_authorised,
  ccop_authorised_by,
  ccop_authorised_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ccop_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_coin_payments') }}
ORDER BY ccop_code, valid_from
