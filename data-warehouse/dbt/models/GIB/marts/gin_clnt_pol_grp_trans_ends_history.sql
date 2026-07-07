-- source: stg_gin_clnt_pol_grp_trans_ends  pk: cgpte_code
SELECT
  cgpte_code,
  cgpte_pol_batch_no,
  cgpte_cgpolt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cgpte_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clnt_pol_grp_trans_ends') }}
ORDER BY cgpte_code, valid_from
