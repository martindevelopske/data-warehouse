-- source: GIB.tq_gis.aki_claims_insured_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_addrs') AS postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physical_addrs') AS physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telephone') AS telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobile_no') AS mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_email_addrs') AS clnt_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnt_pin')  AS cnt_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')    AS id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_number') AS policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'motorvehiclecode') AS motorvehiclecode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'property_id') AS property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chasis_no') AS chasis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'engine_no') AS engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'causation_desc') AS causation_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loss_date_time') AS loss_date_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'location') AS location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event')    AS event,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_date') AS event_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_claims_insured_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
