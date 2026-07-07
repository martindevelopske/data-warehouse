-- source: stg_gis_valuation_improvements  pk: vimp_code
SELECT
  vimp_code,
  vimp_vdt_code,
  vimp_improvement,
  vimp_creation_date,
  vimp_review_date,
  vimp_status,
  vimp_done_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vimp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gis_valuation_improvements') }}
ORDER BY vimp_code, valid_from
