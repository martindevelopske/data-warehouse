-- source: stg_gin_motor__part_ii_p  pk: pol_current_policy_n
SELECT
  pol_current_policy_n,
  pol_current_branch_c,
  pol_current_class_co,
  pol_current_client_c,
  pol_risk_id,
  pol_cover_type,
  pol_current_agency_c,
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
  pol_new_policy_no,
  pol_new_agency_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_current_policy_n ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor__part_ii_p') }}
ORDER BY pol_current_policy_n, valid_from
