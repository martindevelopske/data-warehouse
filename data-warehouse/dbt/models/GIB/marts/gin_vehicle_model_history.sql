-- source: stg_gin_vehicle_model  pk: vmod_code
SELECT
  vmod_code,
  vmod_vmk_code,
  vmod_name,
  vmod_body_type,
  vmod_model_type,
  vmod_year,
  vmod_rare_model,
  vmod_mc_code,
  vmod_body_code,
  vmod_web_show,
  vmod_version,
  vmod_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vmod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vehicle_model') }}
ORDER BY vmod_code, valid_from
