-- source: stg_tqc_inbox_messages  pk: ibx_code
SELECT
  ibx_code,
  ibx_sys_code,
  ibx_sys_module,
  ibx_tel_no,
  ibx_msg,
  ibx_status,
  ibx_date,
  ibx_asgnd_date,
  ibx_msg_replied,
  ibx_usr_informd,
  ibx_asgnd_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ibx_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_inbox_messages') }}
ORDER BY ibx_code, valid_from
