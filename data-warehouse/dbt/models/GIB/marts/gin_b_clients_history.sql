-- source: stg_gin_b_clients  pk: bc_code
SELECT
  bc_code,
  bc_bbf_code,
  bc_prp_code,
  bc_fullname,
  bc_box_no,
  bc_done_date,
  bc_done_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_b_clients') }}
ORDER BY bc_code, valid_from
