-- source: stg_tqc_custom_alert  pk: tca_date
SELECT
  tca_date,
  tca_name,
  tca_sht_desc,
  tca_sys_code,
  tca_email,
  tca_sms,
  tca_email_msgt_code,
  tca_sms_msgt_code,
  tca_check_alert,
  tca_msgt_code,
  tca_alrt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tca_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_custom_alert') }}
ORDER BY tca_date, valid_from
