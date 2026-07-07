-- source: stg_gin_web_payments_161024  pk: iopl_source_ref
SELECT
  iopl_source_ref,
  iopl_tstamp,
  iopl_user,
  iopl_pass,
  iopl_trans_code,
  iopl_accnumber,
  iopl_trx_date,
  iopl_trx_time,
  iopl_trans_amt,
  iopl_sender,
  iopl_tq_status,
  iopl_3rdparty_status,
  iopl_new_acc,
  iopl_paymode,
  iopl_date,
  iopl_code,
  iopl_ewallet,
  iopl_text,
  iopl_success_url,
  iopl_current_url,
  iopl_trans_type,
  iopl_last_error_msg,
  iopl_receipt_no,
  iopl_posted,
  iopl_rct_code,
  iopl_client_notified,
  iopl_sys_sht_desc,
  iopl_businessshortcode,
  iopl_paid_amt,
  iopl_mailed,
  iopl_used_trans_code,
  iopl_total_paid_amt,
  iopl_paymentmode_code,
  iopl_fms_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY iopl_source_ref ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_payments_161024') }}
ORDER BY iopl_source_ref, valid_from
