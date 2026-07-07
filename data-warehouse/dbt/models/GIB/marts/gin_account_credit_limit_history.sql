-- source: stg_gin_account_credit_limit  pk: acl_code
SELECT
  acl_code,
  acl_crl_code,
  acl_credit_limit,
  acl_act_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_account_credit_limit') }}
ORDER BY acl_code, valid_from
