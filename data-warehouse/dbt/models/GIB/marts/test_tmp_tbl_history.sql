-- source: stg_test_tmp_tbl  pk: item_no
SELECT
  item_no,
  description,
  sum_insured,
  maximum_limit_per_event,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY item_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_test_tmp_tbl') }}
ORDER BY item_no, valid_from
