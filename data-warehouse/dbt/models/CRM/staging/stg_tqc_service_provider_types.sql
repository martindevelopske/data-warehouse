-- source: CRM.tq_crm.tqc_service_provider_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spt_code')  AS spt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_sht_desc') AS spt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_name') AS spt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_status') AS spt_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_whtx_rate') AS spt_whtx_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_vat_rate') AS spt_vat_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_suffixes') AS spt_suffixes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_next_no') AS act_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_serial_format') AS act_serial_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_serial_format') AS spt_serial_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_next_no') AS spt_next_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_created_by') AS spt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_created_date') AS spt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_modified_by') AS spt_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_modified_date') AS spt_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_category') AS spt_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_provider_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
