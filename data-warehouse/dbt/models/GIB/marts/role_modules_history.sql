-- source: stg_role_modules  pk: rm_rol_id
SELECT
  rm_rol_id,
  rm_mod_code,
  rm_grant_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rm_rol_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_role_modules') }}
ORDER BY rm_rol_id, valid_from
