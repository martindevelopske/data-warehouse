-- source: stg_tqc_evolve_user_roles  pk: eur_id
SELECT
  eur_id,
  eur_user_id,
  eur_role_id,
  eur_created_by,
  eur_created_at,
  eur_updated_by,
  eur_updated_at,
  eur_expires_at,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eur_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_evolve_user_roles') }}
ORDER BY eur_id, valid_from
