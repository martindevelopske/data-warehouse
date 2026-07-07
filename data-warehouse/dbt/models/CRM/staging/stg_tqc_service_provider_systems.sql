-- source: CRM.tq_crm.tqc_service_provider_systems  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_code')  AS sps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_spr_code') AS sps_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sps_sys_code') AS sps_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sps_wef')  AS sps_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sps_wet')  AS sps_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sps_created_by') AS sps_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_provider_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
