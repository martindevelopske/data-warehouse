-- source: stg_gin_claim_facre_cessions  pk: fcc_code
SELECT
  fcc_code,
  fcc_cmb_claim_no,
  fcc_agnt_agent_code,
  fcc_ipu_code,
  fcc_agent_sht_desc,
  fcc_rate,
  fcc_uwyr,
  fcc_amount,
  fcc_rate_amt,
  fcc_fc_code,
  fcc_facre_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fcc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_facre_cessions') }}
ORDER BY fcc_code, valid_from
