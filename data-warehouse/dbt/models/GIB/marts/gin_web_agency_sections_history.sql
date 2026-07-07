-- source: stg_gin_web_agency_sections  pk: wact_agn_code
SELECT
  wact_agn_code,
  wact_scvts_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wact_agn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_agency_sections') }}
ORDER BY wact_agn_code, valid_from
