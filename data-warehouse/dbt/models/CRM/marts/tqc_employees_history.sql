-- source: stg_tqc_employees  pk: staff_no
SELECT
  staff_no,
  staff_name,
  staff_gender,
  staff_national_id,
  staff_dob,
  staff_date_employeed,
  staff_pin,
  staff_dep_code,
  staff_exit_date,
  staff_status,
  staff_id,
  staff_action,
  staff_done_by,
  staff_done_date,
  staff_authorized_by,
  staff_authorized_date,
  staff_contract_type,
  staff_prd_emailname,
  staff_replacing,
  staff_rank,
  staff_duty_station,
  staff_phone_number,
  staff_brn_code,
  staff_date_employed,
  staff_position,
  staff_role_comments,
  staff_notify_res_assgnm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY staff_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_employees') }}
ORDER BY staff_no, valid_from
