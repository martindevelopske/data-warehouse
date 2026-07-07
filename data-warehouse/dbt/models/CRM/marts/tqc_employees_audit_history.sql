-- source: stg_tqc_employees_audit  pk: stafaud_code
SELECT
  stafaud_code,
  stafaud_staff_no,
  stafaud_staff_name,
  stafaud_staff_gender,
  stafaud_staff_national_id,
  stafaud_staff_dob,
  stafaud_staff_date_employed,
  stafaud_staff_exit_date,
  stafaud_staff_status,
  stafaud_staff_authorized_by,
  stafaud_staff_authorized_date,
  stafaud_staff_id,
  stafaud_staff_action_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY stafaud_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_employees_audit') }}
ORDER BY stafaud_code, valid_from
