-- source: stg_tqc_agencies_emails  pk: agnl_code
SELECT
  agnl_code,
  agnl_agn_acc_no,
  agnl_account_type,
  agnl_agn_acc_name,
  agnl_agn_email_address,
  agnl_agn_email_address1,
  agnl_agn_email_address2,
  agnl_agn_email_address3,
  agnl_agn_email_address4,
  agnl_agn_email_address5,
  agnl_agn_email_address6,
  agnl_agn_email_address7,
  agnl_agn_email_address8,
  agnl_agn_email_address9,
  agnl_agn_email_address10,
  agnl_agn_email_address11,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agencies_emails') }}
ORDER BY agnl_code, valid_from
