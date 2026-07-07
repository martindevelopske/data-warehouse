-- source: stg_gin_credit_limit  pk: crl_code
SELECT
  crl_code,
  crl_from_date,
  crl_to_date,
  crl_brn_code,
  crl_pro_code,
  crl_act_code,
  crl_limit_number,
  crl_periodic,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY crl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_credit_limit') }}
ORDER BY crl_code, valid_from
