-- source: stg_gin_branch_cert_reorder_lvl  pk: bcr_id
SELECT
  bcr_id,
  bcr_ct_code,
  bcr_brn_code,
  bcr_reorder_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bcr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_branch_cert_reorder_lvl') }}
ORDER BY bcr_id, valid_from
