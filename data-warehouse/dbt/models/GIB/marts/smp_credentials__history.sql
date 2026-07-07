-- source: stg_smp_credentials_  pk: owner
SELECT
  owner,
  service_type,
  service_name,
  username,
  password,
  role,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY owner ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_smp_credentials_') }}
ORDER BY owner, valid_from
