-- source: stg_gin_electronic_documents  pk: ged_code
SELECT
  ged_code,
  ged_dd_code,
  ged_dms_id,
  ged_transaction_type,
  ged_recipient_channel,
  ged_recipient,
  ged_document,
  ged_clnt_sent_date,
  ged_clnt_sent_status,
  ged_dms_posted_status,
  ged_dms_response,
  ged_prepared_by,
  ged_prepared_date,
  ged_approved_by,
  ged_approved_date,
  ged_cmb_claim_no,
  ged_pol_batch_no,
  ged_quot_code,
  ged_client_code,
  ged_agent_code,
  ged_client_type,
  ged_agn_sent_status,
  ged_agn_sent_date,
  ged_pip_code,
  ged_pip_sent_status,
  ged_pip_sent_date,
  ged_pip_email_address,
  ged_dispatch_appl,
  ged_rejection_remarks,
  ged_agent_email_address,
  ged_pip_email_address2,
  ged_pip_sent_status2,
  ged_pip_sent_date2,
  ged_pip_email_address3,
  ged_pip_sent_status3,
  ged_pip_sent_date3,
  ged_pip_email_address4,
  ged_pip_sent_status4,
  ged_pip_sent_date4,
  ged_doc_redispatch,
  ged_redispatch_entity,
  ged_geds_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ged_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_electronic_documents') }}
ORDER BY ged_code, valid_from
