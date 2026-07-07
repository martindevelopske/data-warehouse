-- source: stg_tqc_agent_hierarchy_criteria  pk: hcr_sht_desc
SELECT
  hcr_sht_desc,
  hcr_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hcr_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agent_hierarchy_criteria') }}
ORDER BY hcr_sht_desc, valid_from
