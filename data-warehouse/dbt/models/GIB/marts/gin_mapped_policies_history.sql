-- source: stg_gin_mapped_policies  pk: mpol_code
SELECT
  mpol_code,
  mpol_bind_code,
  mpol_gis_policy_no,
  mpol_agnt_policy_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpol_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mapped_policies') }}
ORDER BY mpol_code, valid_from
