-- source: stg_tqc_ldap_servers  pk: ldaps_code
SELECT
  ldaps_code,
  ldaps_server,
  ldaps_domain,
  ldaps_org_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ldaps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_ldap_servers') }}
ORDER BY ldaps_code, valid_from
