-- source: stg_evt_operators  pk: oper_id
SELECT
  oper_id,
  name,
  comments,
  email_service,
  email_address,
  paging_service,
  paging_pin,
  mapi_name,
  smtp_name,
  paging_prefix,
  email_subject,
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
FROM {{ ref('stg_evt_operators') }}
ORDER BY oper_id, valid_from
