-- source: stg_qd_log  pk: id
SELECT
  id,
  context,
  text,
  call_stack,
  created_on,
  created_by,
  changed_on,
  changed_by,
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
FROM {{ ref('stg_qd_log') }}
ORDER BY id, valid_from
