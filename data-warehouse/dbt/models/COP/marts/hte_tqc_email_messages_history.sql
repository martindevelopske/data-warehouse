-- source: stg_hte_tqc_email_messages  pk: rn_
SELECT
  rn_,
  email_agn_code,
  email_clnt_code,
  email_code,
  email_prepared_date,
  email_send_date,
  email_sys_code,
  email_address,
  email_aggregator,
  email_attachment_name,
  email_bcc_addresses,
  email_cc_addresses,
  email_clm_no,
  email_msg,
  email_pol_code,
  email_pol_no,
  email_prepared_by,
  email_quot_code,
  email_sender_addres,
  email_sent_response,
  email_status,
  email_subj,
  email_sys_module,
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
FROM {{ ref('stg_hte_tqc_email_messages') }}
ORDER BY rn_, valid_from
