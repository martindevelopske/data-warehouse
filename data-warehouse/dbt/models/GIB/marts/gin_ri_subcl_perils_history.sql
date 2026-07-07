-- source: stg_gin_ri_subcl_perils  pk: rscp_code
SELECT
  rscp_code,
  rscp_scl_code,
  rscp_sspr_code,
  rscp_per_code,
  rscp_wef,
  rscp_wet,
  rscp_xas_code,
  rscp_xta_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rscp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ri_subcl_perils') }}
ORDER BY rscp_code, valid_from
