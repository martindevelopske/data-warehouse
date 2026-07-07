-- source: stg_log_constraint_errors  pk: constraint_name
SELECT
  constraint_name,
  constraint_type,
  table_name,
  owner,
  r_constraint_name,
  r_owner,
  errorlogged,
  status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY constraint_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_log_constraint_errors') }}
ORDER BY constraint_name, valid_from
