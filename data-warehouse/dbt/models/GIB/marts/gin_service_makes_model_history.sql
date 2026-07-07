-- source: stg_gin_service_makes_model  pk: smm_code
SELECT
  smm_code,
  smm_rs_code,
  smm_vmod_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY smm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_service_makes_model') }}
ORDER BY smm_code, valid_from
