-- source: stg_gin_treaty_participants_bak  pk: trpa_agnt_agent_code
SELECT
  trpa_agnt_agent_code,
  trpa_agnt_sht_desc,
  trpa_rei_code,
  trpa_uw_year,
  trpa_comp_rate,
  trpa_rei_prem_taxable,
  trpa_trs_code,
  trpa_trs_sht_desc,
  trpa_code,
  trpa_gl_account,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trpa_agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_participants_bak') }}
ORDER BY trpa_agnt_agent_code, valid_from
