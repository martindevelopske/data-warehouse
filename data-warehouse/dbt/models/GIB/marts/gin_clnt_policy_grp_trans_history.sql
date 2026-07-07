-- source: stg_gin_clnt_policy_grp_trans  pk: cgpolt_code
SELECT
  cgpolt_code,
  cgpolt_drcr_no,
  cgpolt_remarks,
  cgpolt_cpolg_code,
  cgpolt_wef_date,
  cgpolt_wet_date,
  cgpolt_authorised,
  cgpolt_authorised_by,
  cgpolt_authorised_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cgpolt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clnt_policy_grp_trans') }}
ORDER BY cgpolt_code, valid_from
