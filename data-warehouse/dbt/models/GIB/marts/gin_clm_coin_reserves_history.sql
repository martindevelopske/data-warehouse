-- source: stg_gin_clm_coin_reserves  pk: ccor_code
SELECT
  ccor_code,
  ccor_cmb_claim_no,
  ccor_agnt_agent_code,
  ccor_agent_sht_desc,
  ccor_amount,
  ccor_rate,
  ccor_ggt_trans_no,
  ccor_amount_bcur,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ccor_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_coin_reserves') }}
ORDER BY ccor_code, valid_from
