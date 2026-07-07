-- source: GIB.tq_gis.gin_telematrics_ubi_response  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tubir_code') AS tubir_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tubir_policy_id') AS tubir_policy_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tubir_policy_provider') AS tubir_policy_provider,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tubir_customer_id') AS tubir_customer_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_customer_number') AS tubir_customer_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_customer_name') AS tubir_customer_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_policy_number') AS tubir_policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_delv_personalid') AS tubir_delv_personalid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_device_type') AS tubir_device_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_sign_date') AS tubir_sign_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_start_date') AS tubir_start_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_expiration_date') AS tubir_expiration_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_termination_date') AS tubir_termination_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_unique_request') AS tubir_unique_request,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_security_accepted') AS tubir_security_accepted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_policy_status') AS tubir_policy_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_customer') AS tubir_customer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_custom_pol_fields') AS tubir_custom_pol_fields,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_vehicle_units') AS tubir_vehicle_units,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_policy_type') AS tubir_policy_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tubir_response_dt') AS tubir_response_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tubir_pol_batch_no') AS tubir_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_telematrics_ubi_response'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
