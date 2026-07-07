-- source: stg_gin_treaty_broker_reinsurers  pk: trbr_trpa_code
SELECT
  trbr_trpa_code,
  trbr_agnt_agent_code,
  trbr_agnt_sht_desc,
  trbr_rei_code,
  trbr_uw_year,
  trbr_comp_rate,
  trbr_trs_code,
  trbr_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trbr_trpa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_broker_reinsurers') }}
ORDER BY trbr_trpa_code, valid_from
