-- source: stg_gin_endors_items  pk: ei_pol_batch_no
SELECT
  ei_pol_batch_no,
  ei_desc,
  ei_desc1,
  ei_desc2,
  ei_sum_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ei_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_endors_items') }}
ORDER BY ei_pol_batch_no, valid_from
