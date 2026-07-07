-- source: CRM.tq_crm.tqc_web_temp_clients  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtmp_clnt_code') AS wtmp_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_title') AS wtmp_clnt_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_type') AS wtmp_clnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_fname') AS wtmp_clnt_fname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mname') AS wtmp_clnt_mname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_lname') AS wtmp_clnt_lname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_dob') AS wtmp_clnt_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_type') AS wtmp_clnt_verif_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_code') AS wtmp_clnt_verif_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_expires_at') AS wtmp_clnt_verif_expires_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_gender') AS wtmp_clnt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_email') AS wtmp_clnt_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mobile_no') AS wtmp_clnt_mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_token') AS wtmp_clnt_verif_token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mobile_no_verified') AS wtmp_clnt_mobile_no_verified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_email_verified') AS wtmp_clnt_email_verified,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_temp_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
