-- source: stg_gin_b_clients_old  pk: bc_bbf_code
SELECT
  bc_bbf_code,
  bc_prp_code,
  bc_fullname,
  bc_box_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bc_bbf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_b_clients_old') }}
ORDER BY bc_bbf_code, valid_from
