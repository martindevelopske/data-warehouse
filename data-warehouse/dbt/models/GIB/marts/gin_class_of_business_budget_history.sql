-- source: stg_gin_class_of_business_budget  pk: cobb_code
SELECT
  cobb_code,
  cobb_percentage,
  cobb_amount,
  cobb_cla_code,
  cobb_gby_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cobb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_of_business_budget') }}
ORDER BY cobb_code, valid_from
