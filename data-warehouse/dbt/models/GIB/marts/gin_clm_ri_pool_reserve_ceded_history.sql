-- source: stg_gin_clm_ri_pool_reserve_ceded  pk: crprc_code
SELECT
  crprc_code,
  crprc_cmb_claim_no,
  crprc_uwyr,
  crprc_rate,
  crprc_pol_batch_no,
  crprc_scl_code,
  crprc_ipu_code,
  crprc_clmrev_code,
  crprc_ggt_trans_no,
  crprc_cur_code,
  crprc_cur_symbol,
  crprc_amt,
  crprc_prprd_code,
  crprc_crpc_code,
  crprc_clmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crprc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_ri_pool_reserve_ceded') }}
ORDER BY crprc_code, valid_from
