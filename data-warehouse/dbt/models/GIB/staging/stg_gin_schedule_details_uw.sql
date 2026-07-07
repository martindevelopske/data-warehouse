-- source: GIB.tq_gis.gin_schedule_details_uw  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd_code')   AS sd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd_risk_code') AS sd_risk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd_version') AS sd_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sd_organization_code') AS sd_organization_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sd_details') AS sd_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sd_transaction_type') AS sd_transaction_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_schedule_details_uw'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
