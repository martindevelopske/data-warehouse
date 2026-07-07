-- source: stg_gin_deductibles  pk: ded_item_no
SELECT
  ded_item_no,
  ded_deductible,
  ded_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ded_item_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_deductibles') }}
ORDER BY ded_item_no, valid_from
