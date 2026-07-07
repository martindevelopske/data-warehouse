-- source: stg_gin_agent_cert_scrn_order  pk: agco_agn_code
SELECT
  agco_agn_code,
  agco_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agco_agn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agent_cert_scrn_order') }}
ORDER BY agco_agn_code, valid_from
