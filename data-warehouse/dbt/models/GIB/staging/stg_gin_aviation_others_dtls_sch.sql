-- source: GIB.tq_gis.gin_aviation_others_dtls_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aod_code')  AS aod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aod_ipu_pol_batch_no') AS aod_ipu_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_limitations_use') AS aod_limitations_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_geographical_limits') AS aod_geographical_limits,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_authorised_pilots') AS aod_authorised_pilots,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_garage_capacity') AS aod_garage_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aod_ipu_code') AS aod_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_clauses_appl') AS aod_clauses_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_member') AS aod_member,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_member_no') AS aod_member_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aod_authorised_driver') AS aod_authorised_driver,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aod_qr_code') AS aod_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aviation_others_dtls_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
