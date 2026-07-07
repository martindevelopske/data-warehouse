-- source: stg_evt_operators_systems  pk: oper_id
SELECT
  oper_id,
  service_type,
  system_name,
  email_schedule,
  paging_schedule,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oper_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_operators_systems') }}
ORDER BY oper_id, valid_from
