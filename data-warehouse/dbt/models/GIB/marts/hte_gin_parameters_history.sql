-- source: stg_hte_gin_parameters  pk: rn_
SELECT
  rn_,
  param_code,
  param_org_code,
  param_version,
  param_desc,
  param_name,
  param_status,
  param_value,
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
FROM {{ ref('stg_hte_gin_parameters') }}
ORDER BY rn_, valid_from
