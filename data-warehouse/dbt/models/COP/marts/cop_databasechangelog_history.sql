-- source: stg_databasechangelog  pk: id
SELECT
  id,
  author,
  filename,
  dateexecuted,
  orderexecuted,
  exectype,
  md5sum,
  description,
  comments,
  tag,
  liquibase,
  contexts,
  labels,
  deployment_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_databasechangelog') }}
ORDER BY id, valid_from
