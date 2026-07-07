-- source: stg_gin_prem_cover_periods  pk: pcp_code
SELECT
  pcp_code,
  pcp_cover_from,
  pcp_cover_to,
  pcp_scl_code_code,
  pcp_sec_sect_code_code,
  pcp_bind_code_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pcp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prem_cover_periods') }}
ORDER BY pcp_code, valid_from
