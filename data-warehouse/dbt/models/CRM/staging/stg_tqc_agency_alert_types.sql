-- source: CRM.tq_crm.tqc_agency_alert_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agat_id')   AS agat_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agat_name') AS agat_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agat_desc') AS agat_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_alert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
