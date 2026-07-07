-- source: stg_gin_claim_rein_pool_cessions  pk: crpc_code
SELECT
  crpc_code,
  crpc_cmb_claim_no,
  crpc_uwyr,
  crpc_rate,
  crpc_pol_batch_no,
  crpc_scl_code,
  crpc_pol_cur_code,
  crpc_pool_cur_code,
  crpc_pol_cur_symbol,
  crpc_pool_cur_symbol,
  crpc_prprd_code,
  crpc_scrpr_code,
  crpc_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crpc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_rein_pool_cessions') }}
ORDER BY crpc_code, valid_from
