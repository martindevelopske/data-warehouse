-- source: stg_tqc_system_mails  pk: mail_type
SELECT
  mail_type,
  mail_server_name,
  mail_host,
  mail_username,
  mail_password,
  mail_port,
  mail_email,
  mail_in_out,
  mail_secure,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mail_type ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_mails') }}
ORDER BY mail_type, valid_from
