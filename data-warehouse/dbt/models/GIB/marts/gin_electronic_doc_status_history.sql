-- source: stg_gin_electronic_doc_status  pk: geds_code
SELECT
  geds_code,
  geds_dd_code,
  geds_status,
  geds_prepared_by,
  geds_prepared_date,
  geds_approved_by,
  geds_approved_date,
  geds_pol_batch_no,
  geds_agn_accholder,
  geds_rejection_remarks,
  geds_pip_email_address,
  geds_pip_email_address2,
  geds_pip_email_address3,
  geds_pip_email_address4,
  geds_clnt_email_addrs,
  geds_doc_redispatch,
  geds_redispatch_entity,
  geds_company_email,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY geds_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_doc_status') }}
ORDER BY geds_code, valid_from
