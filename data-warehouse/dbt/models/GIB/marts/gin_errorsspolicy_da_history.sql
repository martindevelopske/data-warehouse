-- source: stg_gin_errorsspolicy_da  pk: pol_lvl
SELECT
  pol_lvl,
  pol_current_policy_n,
  pol_current_branch_c,
  pol_current_class_co,
  pol_u_w_year,
  pol_current_serial_n,
  pol_current_client_c,
  pol_details,
  pol_agency,
  pol_from,
  pol_to,
  pol_renewal_date,
  pol_stamp_duty,
  pol_training_levy,
  pol_phcf,
  pol_sum_insured,
  pol_premium,
  pol_name_of_insured,
  pol_status,
  pol_new_branch_code,
  pol_new_class_code,
  pol_new_serial_no,
  pol_year_date_format,
  pol_new_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_lvl ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_errorsspolicy_da') }}
ORDER BY pol_lvl, valid_from
