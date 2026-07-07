-- source: stg_dev_changes  pk: ddl_date
SELECT
  ddl_date,
  owner,
  type,
  name,
  sysevent,
  sql_txt,
  change_saved,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ddl_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_dev_changes') }}
ORDER BY ddl_date, valid_from
