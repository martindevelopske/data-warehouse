-- source: stg_aki_clm_drivers_tb  pk: driver_name
SELECT
  driver_name,
  telephone,
  pin,
  driving_license_no,
  driver_dob,
  drivers_dl_date,
  id_no,
  driver_gender,
  occupation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY driver_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_clm_drivers_tb') }}
ORDER BY driver_name, valid_from
