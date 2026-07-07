-- source: stg_gin_gl_trans_not_posted  pk: gltran_tran_no
SELECT
  gltran_tran_no,
  description,
  user_name,
  agent_code,
  uw_or_clm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gltran_tran_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gl_trans_not_posted') }}
ORDER BY gltran_tran_no, valid_from
