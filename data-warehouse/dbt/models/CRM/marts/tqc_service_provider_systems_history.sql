-- source: stg_tqc_service_provider_systems  pk: sps_code
SELECT
  sps_code,
  sps_spr_code,
  sps_sys_code,
  sps_wef,
  sps_wet,
  sps_created_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_provider_systems') }}
ORDER BY sps_code, valid_from
