-- source: stg_gin_clm_facre_reserve_ceded  pk: cfrc_code
SELECT
  cfrc_code,
  cfrc_fc_code,
  cfrc_cmb_claim_no,
  cfrc_agnt_agent_code,
  cfrc_agent_sht_desc,
  cfrc_amount,
  cfrc_uwyr,
  cfrc_rate,
  cfrc_acpr_code,
  cfrc_acpr_sht_desc,
  cfrc_pol_batch_no,
  cfrc_scl_code,
  cfrc_pol_cur_code,
  cfrc_pol_cur_symbol,
  cfrc_clmrev_code,
  cfrc_ggt_trans_no,
  cfrc_amount_bcur,
  cfrc_facre_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfrc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_facre_reserve_ceded') }}
ORDER BY cfrc_code, valid_from
