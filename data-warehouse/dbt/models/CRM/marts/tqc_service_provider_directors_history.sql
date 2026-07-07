-- source: stg_tqc_service_provider_directors  pk: spd_code
SELECT
  spd_code,
  spd_spr_code,
  spd_year,
  spd_name,
  spd_qualifications,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_service_provider_directors') }}
ORDER BY spd_code, valid_from
