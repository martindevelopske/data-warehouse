-- source: GIB.tq_gis.gin_electronic_doc_status  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geds_code') AS geds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geds_dd_code') AS geds_dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_status') AS geds_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_prepared_by') AS geds_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_prepared_date') AS geds_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_approved_by') AS geds_approved_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_approved_date') AS geds_approved_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geds_pol_batch_no') AS geds_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_agn_accholder') AS geds_agn_accholder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_rejection_remarks') AS geds_rejection_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_pip_email_address') AS geds_pip_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_pip_email_address2') AS geds_pip_email_address2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_pip_email_address3') AS geds_pip_email_address3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_pip_email_address4') AS geds_pip_email_address4,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_clnt_email_addrs') AS geds_clnt_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_doc_redispatch') AS geds_doc_redispatch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_redispatch_entity') AS geds_redispatch_entity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geds_company_email') AS geds_company_email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_electronic_doc_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
