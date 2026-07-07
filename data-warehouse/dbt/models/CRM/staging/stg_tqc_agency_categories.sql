-- source: CRM.tq_crm.tqc_agency_categories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_code')  AS agc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agc_sht_desc') AS agc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agc_desc') AS agc_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
