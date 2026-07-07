-- source: CRM.tq_crm.tqc_agency_loading_temp  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_code') AS agn_account_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_type') AS agn_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_name') AS agn_account_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_address1') AS agn_address1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_address2') AS agn_address2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_city_town_code') AS agn_city_town_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_gender') AS agn_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_contact_person') AS agn_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_phone_number') AS agn_phone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_fax_number') AS agn_fax_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_email_address') AS agn_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_joining_date') AS agn_joining_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_posted_on') AS agn_posted_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_branch') AS agn_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_old_branch') AS agn_old_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_nl_code') AS agn_nl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agn_id')    AS agn_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_loading_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
