-- source: CRM.tq_crm.temp_agency  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_sht_desc') AS agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_account_manager') AS agn_account_manager,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'temp_agency'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
