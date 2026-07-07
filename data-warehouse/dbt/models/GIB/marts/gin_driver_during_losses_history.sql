-- source: stg_gin_driver_during_losses  pk: ddl_code
SELECT
  ddl_code,
  ddl_mcp_code,
  ddl_cmb_claim_no,
  ddl_name,
  ddl_drv_type,
  ddl_licence_no,
  ddl_issue_date,
  ddl_expiry_date,
  ddl_endorsment,
  ddl_emp_yr,
  ddl_emp_mon,
  ddl_acc_hist,
  ddl_police_chg,
  ddl_occupation,
  ddl_dob,
  ddl_postal_addrs,
  ddl_town,
  ddl_country,
  ddl_phone,
  ddl_employed,
  ddl_experience,
  ddl_liability,
  ddl_remarks,
  ddl_drv_own_vehicle,
  ddl_drv_insurer,
  ddl_drv_pol_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_driver_during_losses') }}
ORDER BY ddl_code, valid_from
