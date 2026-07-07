-- source: CRM.tq_crm.tqc_iprs_data  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'iprs_code') AS iprs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_idno') AS iprs_idno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_pinno') AS iprs_pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_passport') AS iprs_passport,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_dob') AS iprs_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_firstname') AS iprs_firstname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_surname') AS iprs_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_othernames') AS iprs_othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_gender') AS iprs_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_fetch_type') AS iprs_fetch_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_validated_by') AS iprs_validated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iprs_validated_dt') AS iprs_validated_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_iprs_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
