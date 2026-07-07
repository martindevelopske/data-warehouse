-- source: CRM.tq_crm.tqc_agency_service_providers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnt_code') AS agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnt_spr_code') AS agnt_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnt_agn_code') AS agnt_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_service_providers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
