-- source: stg_user_roles  pk: ur_usr_id
SELECT
  ur_usr_id,
  ur_rol_id,
  ur_cr_date,
  ur_usr_rol_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ur_usr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_user_roles') }}
ORDER BY ur_usr_id, valid_from
