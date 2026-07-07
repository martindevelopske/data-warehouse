-- source: stg_pmu_os_clm_dec03  pk: claimno
SELECT
  claimno,
  policy,
  clientac,
  agency,
  grsos,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pmu_os_clm_dec03') }}
ORDER BY claimno, valid_from
