-- source: stg_gin_enqry_print  pk: gep_pol_batch_no
SELECT
  gep_pol_batch_no,
  gep_user,
  gep_user_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gep_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_enqry_print') }}
ORDER BY gep_pol_batch_no, valid_from
