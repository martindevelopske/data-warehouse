-- source: stg_hte_gin_dp_configs  pk: rn_
SELECT
  rn_,
  dpc_code,
  dpc_organization_code,
  dpc_version,
  dpc_description,
  dpc_name,
  dpc_platform,
  dpc_value,
  dpc_visible,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_dp_configs') }}
ORDER BY rn_, valid_from
