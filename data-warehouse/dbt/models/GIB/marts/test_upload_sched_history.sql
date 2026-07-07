-- source: stg_test_upload_sched  pk: sr_no
SELECT
  sr_no,
  property_descripton,
  qtyy,
  declared_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sr_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_test_upload_sched') }}
ORDER BY sr_no, valid_from
