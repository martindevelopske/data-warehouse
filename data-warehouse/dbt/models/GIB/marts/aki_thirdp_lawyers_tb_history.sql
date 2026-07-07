-- source: stg_aki_thirdp_lawyers_tb  pk: advocate_handling
SELECT
  advocate_handling,
  advocate_address,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY advocate_handling ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_thirdp_lawyers_tb') }}
ORDER BY advocate_handling, valid_from
