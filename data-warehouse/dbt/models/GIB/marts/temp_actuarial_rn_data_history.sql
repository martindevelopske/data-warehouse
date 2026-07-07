-- source: stg_temp_actuarial_rn_data  pk: policy_no
SELECT
  policy_no,
  production_2023,
  production_2024,
  type_of_business,
  policy_count,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_actuarial_rn_data') }}
ORDER BY policy_no, valid_from
