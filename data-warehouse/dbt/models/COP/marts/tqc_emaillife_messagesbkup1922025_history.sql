-- source: stg_tqc_emaillife_messagesbkup1922025  pk: email_code
SELECT
  email_code,
  email_sys_code,
  email_sys_module,
  email_clnt_code,
  email_agn_code,
  email_pol_code,
  email_pol_no,
  email_clm_no,
  email_quot_code,
  email_address,
  email_subj,
  email_msg,
  email_status,
  email_prepared_by,
  email_prepared_date,
  email_send_date,
  email_from,
  email_usr_code,
  email_sent_response,
  email_quot_no,
  email_sender_addres,
  email_to_send_date,
  email_to_send_dt,
  email_html_msg,
  email_is_html,
  email_cc_mail,
  email_rpt_code,
  email_endr_code,
  email_prod_code,
  email_date_from,
  email_date_to,
  email_reg_id_no,
  sms_delivery_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY email_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_emaillife_messagesbkup1922025') }}
ORDER BY email_code, valid_from
