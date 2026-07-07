-- source: stg_gin_mail_register  pk: mail_code
SELECT
  mail_code,
  mail_bd_brn_code,
  mail_bd_dept_code,
  mail_receive_date,
  mail_origin,
  mail_addressed_to,
  mail_received_by,
  mail_ma_code,
  mail_action_alloc_dt,
  mail_action_alloc_by,
  mail_action_by,
  mail_action_date,
  mail_auth_by,
  mail_auth_date,
  mail_mt_code,
  mail_remarks,
  mail_read,
  mail_read_by,
  mail_allocated_to,
  mail_alloc_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mail_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mail_register') }}
ORDER BY mail_code, valid_from
