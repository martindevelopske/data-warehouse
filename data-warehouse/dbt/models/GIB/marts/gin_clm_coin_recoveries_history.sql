-- source: stg_gin_clm_coin_recoveries  pk: ccorc_code
SELECT
  ccorc_code,
  ccorc_cmb_claim_no,
  ccorc_agnt_agent_code,
  ccorc_clmr_code,
  ccorc_agent_sht_desc,
  ccorc_amount,
  ccorc_rate,
  ccorc_ggt_trans_no,
  ccorc_amount_bcur,
  ccorc_authorised,
  ccorc_authorised_by,
  ccorc_authorised_dt,
  ccorc_vat_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ccorc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_coin_recoveries') }}
ORDER BY ccorc_code, valid_from
