-- source: stg_gin_policy_travelers  pk: quot_code
SELECT
  quot_code,
  surname,
  other_names,
  dob,
  passport,
  beneficiary,
  tel_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY quot_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_travelers') }}
ORDER BY quot_code, valid_from
