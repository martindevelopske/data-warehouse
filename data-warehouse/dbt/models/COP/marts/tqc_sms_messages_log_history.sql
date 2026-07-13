-- source: stg_tqc_sms_messages_log  pk: sms_code
SELECT
  sms_code,
  sms_prev_sys_code,
  sms_sys_code,
  sms_prev_sys_module,
  sms_sys_module,
  sms_prev_clnt_code,
  sms_clnt_code,
  sms_prev_agn_code,
  sms_agn_code,
  sms_prev_pol_code,
  sms_pol_code,
  sms_prev_pol_no,
  sms_pol_no,
  sms_prev_clm_no,
  sms_clm_no,
  sms_prev_tel_no,
  sms_tel_no,
  sms_prev_msg,
  sms_msg,
  sms_prev_status,
  sms_status,
  sms_prev_prepared_by,
  sms_prepared_by,
  sms_prev_prepared_date,
  sms_prepared_date,
  sms_prev_send_date,
  sms_send_date,
  sms_prev_quot_code,
  sms_quot_code,
  sms_prev_quot_no,
  sms_quot_no,
  sms_prev_usr_code,
  sms_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sms_messages_log') }}
ORDER BY sms_code, valid_from
