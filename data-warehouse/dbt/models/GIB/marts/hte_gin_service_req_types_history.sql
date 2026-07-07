-- source: stg_hte_gin_service_req_types  pk: rn_
SELECT
  rn_,
  req_code,
  req_organization_code,
  req_version,
  req_description,
  req_name,
  req_platform,
  req_priority,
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
FROM {{ ref('stg_hte_gin_service_req_types') }}
ORDER BY rn_, valid_from
