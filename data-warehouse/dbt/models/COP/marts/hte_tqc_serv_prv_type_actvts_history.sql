-- source: stg_hte_tqc_serv_prv_type_actvts  pk: rn_
SELECT
  rn_,
  spta_code,
  spta_email_msgt_code,
  spta_report_days,
  spta_sms_msgt_code,
  spta_spt_code,
  spta_desc,
  spta_send_email_default,
  spta_send_msg_default,
  spta_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_serv_prv_type_actvts') }}
ORDER BY rn_, valid_from
