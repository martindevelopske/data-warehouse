-- source: stg_gin_claim_coinsurers  pk: clco_agnt_agent_code
SELECT
  clco_agnt_agent_code,
  clco_agnt_sht_desc,
  clco_gl_code,
  clco_lead,
  clco_perct,
  clco_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clco_agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_coinsurers') }}
ORDER BY clco_agnt_agent_code, valid_from
