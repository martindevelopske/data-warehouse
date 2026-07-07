-- source: CRM.tq_crm.tqc_service_provider_directors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_code')  AS spd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_spr_code') AS spd_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_year')  AS spd_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spd_name') AS spd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spd_qualifications') AS spd_qualifications,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_provider_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
