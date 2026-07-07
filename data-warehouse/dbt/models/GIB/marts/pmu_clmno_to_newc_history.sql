-- source: stg_pmu_clmno_to_newc  pk: oldclmno
SELECT
  oldclmno,
  newclmno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oldclmno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pmu_clmno_to_newc') }}
ORDER BY oldclmno, valid_from
