-- source: stg_tqc_tax_auth  pk: auth_code
SELECT
  auth_code,
  auth_sht_code,
  auth_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY auth_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_tax_auth') }}
ORDER BY auth_code, valid_from
