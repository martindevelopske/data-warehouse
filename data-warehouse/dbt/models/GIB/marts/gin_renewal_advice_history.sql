-- source: stg_gin_renewal_advice  pk: gra_pol_batch_no
SELECT
  gra_pol_batch_no,
  gra_user,
  gra_user_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gra_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_renewal_advice') }}
ORDER BY gra_pol_batch_no, valid_from
