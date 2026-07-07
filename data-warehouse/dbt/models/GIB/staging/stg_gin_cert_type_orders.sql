-- source: GIB.tq_gis.gin_cert_type_orders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cto_code')  AS cto_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_sht_desc') AS cto_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_prepared_by') AS cto_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_prepared_date') AS cto_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_date') AS cto_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_recipient') AS cto_recipient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_authorized_date') AS cto_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_authorized_by') AS cto_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_status') AS cto_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cto_amount') AS cto_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_chq_no') AS cto_chq_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cto_chq_amount') AS cto_chq_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_chq_date') AS cto_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_chq_auth_by') AS cto_chq_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_payee') AS cto_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_authorized') AS cto_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_remarks') AS cto_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_status_updt_by') AS cto_status_updt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cto_status_updt_date') AS cto_status_updt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cto_spr_code') AS cto_spr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_type_orders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
