-- source: stg_gin_clnt_grp_policies  pk: cgpol_code
SELECT
  cgpol_code,
  cgpol_cpolg_code,
  cgpol_grp_pol_no,
  cgpol_pol_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cgpol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clnt_grp_policies') }}
ORDER BY cgpol_code, valid_from
