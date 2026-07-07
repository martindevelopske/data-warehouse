-- source: stg_gin_admin_fee_setup  pk: afs_code
SELECT
  afs_code,
  afs_agn_code,
  afs_clnt_code,
  afs_pol_policy_no,
  afs_wef,
  afs_wet,
  afs_date,
  afs_agn_rate,
  afs_clnt_rate,
  afs_pol_rate,
  afs_whtax_applicable,
  afs_prepared_by,
  afs_prepared_date,
  afs_updated_by,
  afs_updated_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY afs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_admin_fee_setup') }}
ORDER BY afs_code, valid_from
