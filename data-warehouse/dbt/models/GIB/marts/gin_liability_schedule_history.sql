-- source: stg_gin_liability_schedule  pk: lias_the_business
SELECT
  lias_the_business,
  lias_one_prd_limit,
  lias_one_acc_limit,
  lias_the_premises,
  lias_elvt_desc,
  lias_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lias_the_business ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_liability_schedule') }}
ORDER BY lias_the_business, valid_from
