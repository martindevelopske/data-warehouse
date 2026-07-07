-- source: stg_tqc_account_passwords  pk: pwd_code
SELECT
  pwd_code,
  pwd_value,
  pwd_user_code,
  pwd_user_type,
  pwd_created_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pwd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_account_passwords') }}
ORDER BY pwd_code, valid_from
