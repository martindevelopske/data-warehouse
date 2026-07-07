-- source: stg_tqc_evolve_role_permissions  pk: erp_id
SELECT
  erp_id,
  erp_role_id,
  erp_permission_id,
  erp_expires_at,
  erp_created_by,
  erp_created_at,
  erp_updated_by,
  erp_updated_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY erp_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_evolve_role_permissions') }}
ORDER BY erp_id, valid_from
