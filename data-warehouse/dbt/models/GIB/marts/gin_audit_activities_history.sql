-- source: stg_gin_audit_activities  pk: aa_code
SELECT
  aa_code,
  aa_table_name,
  aa_store_flag,
  aa_store_what_it_was,
  aa_store_what_it_is,
  aa_table_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_audit_activities') }}
ORDER BY aa_code, valid_from
