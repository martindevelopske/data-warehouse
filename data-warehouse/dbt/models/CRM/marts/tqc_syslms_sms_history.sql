-- source: stg_tqc_syslms_sms  pk: tssl_desc
SELECT
  tssl_desc,
  tssl_url,
  tssl_username,
  tssl_password,
  tssl_source,
  tssl_code,
  tssl_default,
  tssl_connectorrule,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tssl_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_syslms_sms') }}
ORDER BY tssl_desc, valid_from
