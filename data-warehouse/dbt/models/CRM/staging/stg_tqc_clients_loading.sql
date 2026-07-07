-- source: CRM.tq_crm.tqc_clients_loading  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_code') AS clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_insured') AS clnt_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_address1') AS clnt_address1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_address2') AS clnt_address2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_town') AS clnt_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_phone1') AS clnt_phone1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_phone2') AS clnt_phone2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_fax') AS clnt_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_email') AS clnt_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_gender') AS clnt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_title') AS clnt_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_policy_number') AS clnt_policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_agn_code') AS clnt_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_posted_by') AS clnt_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_posted_on') AS clnt_posted_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_branch') AS clnt_branch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_id')   AS clnt_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_clients_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
