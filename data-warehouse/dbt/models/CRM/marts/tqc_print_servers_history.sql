-- source: stg_tqc_print_servers  pk: serv_code
SELECT
  serv_code,
  serv_name,
  serv_filter,
  serv_uri,
  serv_filter_command,
  serv_sec_username,
  serv_sec_password,
  serv_sec_auth_type,
  serv_sec_encrpt_type,
  serv_proxy_host,
  serv_proxy_port,
  serv_proxy_username,
  serv_proxy_pasword,
  serv_proxy_authen_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY serv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_print_servers') }}
ORDER BY serv_code, valid_from
