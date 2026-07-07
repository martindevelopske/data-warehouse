-- source: stg_tqc_system_sms  pk: tss_desc
SELECT
  tss_desc,
  tss_url,
  tss_username,
  tss_password,
  tss_source,
  tss_code,
  tss_default,
  tss_connectorrule,
  tss_proxy_url,
  tss_proxy_app,
  tss_harshed_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tss_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_sms') }}
ORDER BY tss_desc, valid_from
