-- source: GIB.tq_gis.aki_hospital_dtls_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'facility_name') AS facility_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_postal_address') AS spr_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_physical_address') AS spr_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_phone') AS spr_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twn_name') AS twn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contact_name') AS contact_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimant_ref_no') AS claimant_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'appoint_date') AS appoint_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_hospital_dtls_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
