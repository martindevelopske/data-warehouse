-- source: stg_gin_cont_plant_mach  pk: copm_code
SELECT
  copm_code,
  copm_ipu_code,
  copm_plant_insured,
  copm_exposed_hazards,
  copm_extra_charges,
  copm_inland_transport,
  copm_qr_code,
  copm_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY copm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cont_plant_mach') }}
ORDER BY copm_code, valid_from
