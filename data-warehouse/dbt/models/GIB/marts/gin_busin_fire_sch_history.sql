-- source: stg_gin_busin_fire_sch  pk: bfs_code
SELECT
  bfs_code,
  bfs_ipu_code,
  bfs_item,
  bfs_si,
  bfs_item_no,
  bfs_qr_code,
  bfs_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bfs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_busin_fire_sch') }}
ORDER BY bfs_code, valid_from
