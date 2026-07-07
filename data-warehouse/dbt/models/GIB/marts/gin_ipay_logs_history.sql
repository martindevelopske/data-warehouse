-- source: stg_gin_ipay_logs  pk: iopl_code
SELECT
  iopl_code,
  iopl_source_ref,
  iopl_tstamp,
  iopl_text,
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
  iopl_ewallet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY iopl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ipay_logs') }}
ORDER BY iopl_code, valid_from
