-- source: stg_gin_client_disc_policies  pk: cdscp_code
SELECT
  cdscp_code,
  cdscp_cdisc_code,
  cdscp_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cdscp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_client_disc_policies') }}
ORDER BY cdscp_code, valid_from
