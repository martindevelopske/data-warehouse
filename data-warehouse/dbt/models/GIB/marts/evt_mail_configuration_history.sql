-- source: stg_evt_mail_configuration  pk: current_selection
SELECT
  current_selection,
  smtp_user,
  smtp_server,
  mapi_user,
  mapi_password,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY current_selection ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_mail_configuration') }}
ORDER BY current_selection, valid_from
