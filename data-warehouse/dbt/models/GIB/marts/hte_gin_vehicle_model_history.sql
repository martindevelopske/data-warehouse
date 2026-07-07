-- source: stg_hte_gin_vehicle_model  pk: rn_
SELECT
  rn_,
  vmod_code,
  vmod_org_code,
  vmod_vmk_code,
  vmod_year,
  vmod_version,
  vmod_body_type,
  vmod_model_type,
  vmod_name,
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
FROM {{ ref('stg_hte_gin_vehicle_model') }}
ORDER BY rn_, valid_from
