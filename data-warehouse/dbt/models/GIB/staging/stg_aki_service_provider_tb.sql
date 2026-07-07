-- source: GIB.tq_gis.aki_service_provider_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'spt_name') AS spt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'provider_name') AS provider_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_postal_address') AS spr_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_physical_address') AS spr_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_phone') AS spr_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin')      AS pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'appoint_date') AS appoint_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'estimate_fee') AS estimate_fee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_name') AS twn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'completion_remarks') AS completion_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_service_provider_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
