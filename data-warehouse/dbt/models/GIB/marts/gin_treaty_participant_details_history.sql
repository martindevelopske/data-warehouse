-- source: stg_gin_treaty_participant_details  pk: trpd_agnt_agent_code
SELECT
  trpd_agnt_agent_code,
  trpd_agnt_sht_desc,
  trpd_rei_code,
  trpd_uw_year,
  trpd_comp_rate,
  trpd_trs_code,
  trpd_trpa_agnt_agent_code,
  trpd_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trpd_agnt_agent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_participant_details') }}
ORDER BY trpd_agnt_agent_code, valid_from
