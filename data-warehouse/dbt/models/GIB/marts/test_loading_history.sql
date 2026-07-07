-- source: stg_test_loading  pk: fsch_property_insured
SELECT
  fsch_property_insured,
  fsch_amt,
  fsch_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fsch_property_insured ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_test_loading') }}
ORDER BY fsch_property_insured, valid_from
