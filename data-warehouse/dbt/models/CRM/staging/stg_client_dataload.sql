-- source: CRM.tq_crm.client_dataload  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_code') AS client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_dob') AS client_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address') AS physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address') AS postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telephone_no') AS telephone_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fax')      AS fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')    AS id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')   AS pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_bank_name') AS client_bank_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bank_branch') AS bank_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bank_acct_no') AS bank_acct_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passport_no') AS passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'credit_allowed') AS credit_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'credit_limit') AS credit_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'marital_status') AS marital_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comm_mode') AS comm_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'payment_mode') AS payment_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_type') AS client_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_title') AS client_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch_code') AS branch_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'client_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
