-- source: CRM.tq_crm.tqc_parties  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_code')   AS pa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_identity_type') AS pa_identity_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_identity_number') AS pa_identity_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_name')  AS pa_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_wef')   AS pa_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_wet')   AS pa_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_category') AS pa_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_issuer_cou_code') AS pa_issuer_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_residence_cou_code') AS pa_residence_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_created_date') AS pa_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_profile_picture') AS pa_profile_picture,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_gender') AS pa_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_pin_number') AS pa_pin_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_date_of_birth') AS pa_date_of_birth,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_org_code') AS pa_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_account_code') AS pa_account_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pa_org_grp_code') AS pa_org_grp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_created_by') AS pa_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_modified_by') AS pa_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pa_modified_date') AS pa_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_parties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
