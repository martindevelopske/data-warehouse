-- source: stg_gin_scheme_3s  pk: sch3_code
SELECT
  sch3_code,
  sch3_journey_det,
  sch3_git_code,
  sch3_ipp_code,
  sch3_ipu_code,
  sch3_sum_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sch3_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scheme_3s') }}
ORDER BY sch3_code, valid_from
