-- source: stg_tqc_alert_types  pk: alrt_code
SELECT
  alrt_code,
  alrt_type,
  alrt_sys_code,
  alrt_email,
  alrt_sms,
  alrt_screen,
  alrt_email_msgt_code,
  alrt_sms_msgt_code,
  alrt_grp_usr_code,
  alrt_norm_auto,
  alrt_check_alert,
  alrt_sht_desc,
  alrt_msgt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY alrt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_alert_types') }}
ORDER BY alrt_code, valid_from
