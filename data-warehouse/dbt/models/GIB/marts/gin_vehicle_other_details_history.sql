-- source: stg_gin_vehicle_other_details  pk: vod_drv_exp_since
SELECT
  vod_drv_exp_since,
  vod_drv_prone_to,
  vod_other_driver,
  vod_licence_issue_dt,
  vod_licence_expiry_dt,
  vod_other_driver_name,
  vod_provisional_licence,
  vod_prone_details,
  vod_convict,
  vod_convict_details,
  vod_driver_dob,
  vod_accident_details,
  vod_license_no,
  vod_ipp_code,
  vod_ipu_code,
  vod_other_driver_occupation,
  vod_itemno,
  vod_code,
  vod_driver_pinno,
  vod_driver_gender,
  vod_pin_no,
  vod_qr_code,
  vod_qsr_code,
  vod_emp_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vod_drv_exp_since ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_vehicle_other_details') }}
ORDER BY vod_drv_exp_since, valid_from
