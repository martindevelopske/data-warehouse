-- source: stg_gin_reconcile_mapping  pk: rcmap_code
SELECT
  rcmap_code,
  rcmap_mtran_no,
  rcmap_rcln_code,
  rcmap_map_code,
  rcmap_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcmap_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reconcile_mapping') }}
ORDER BY rcmap_code, valid_from
