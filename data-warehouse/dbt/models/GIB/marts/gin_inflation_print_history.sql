-- source: stg_gin_inflation_print  pk: gip_pol_batch_no
SELECT
  gip_pol_batch_no,
  gip_user,
  gip_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gip_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_inflation_print') }}
ORDER BY gip_pol_batch_no, valid_from
