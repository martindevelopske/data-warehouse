-- source: stg_gin_aki_transhipping_at  pk: tsa_code
SELECT
  tsa_code,
  tsa_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aki_transhipping_at') }}
ORDER BY tsa_code, valid_from
