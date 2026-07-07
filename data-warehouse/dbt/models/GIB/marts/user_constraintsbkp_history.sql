-- source: stg_user_constraintsbkp  pk: owner
SELECT
  owner,
  constraint_name,
  constraint_type,
  table_name,
  r_owner,
  r_constraint_name,
  delete_rule,
  status,
  deferrable,
  deferred,
  validated,
  generated,
  bad,
  rely,
  last_change,
  index_owner,
  index_name,
  invalid,
  view_related,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY owner ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_user_constraintsbkp') }}
ORDER BY owner, valid_from
