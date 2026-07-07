-- source: CRM.tq_crm.tqc_contact_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_code') AS cntct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_tpa_code') AS cntct_tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_title') AS cntct_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_receive_edoc') AS cntct_receive_edoc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_email_address') AS cntct_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_sms_number') AS cntct_sms_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_phone_number') AS cntct_phone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_fax_number') AS cntct_fax_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_title_id') AS cntct_title_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_social_media_url') AS cntct_social_media_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_website_url') AS cntct_website_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_contact_channel') AS cntct_contact_channel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_whatsapp_number') AS cntct_whatsapp_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_email_verified') AS cntct_email_verified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_phone_verified') AS cntct_phone_verified,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_modified_date') AS cntct_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_modified_by') AS cntct_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_created_date') AS cntct_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_created_by') AS cntct_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_contact_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
