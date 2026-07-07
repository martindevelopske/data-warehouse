-- source: GIB.tq_gis.gin_credit_limit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crl_code')  AS crl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crl_from_date') AS crl_from_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crl_to_date') AS crl_to_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crl_brn_code') AS crl_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crl_pro_code') AS crl_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crl_act_code') AS crl_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crl_limit_number') AS crl_limit_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crl_periodic') AS crl_periodic,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_credit_limit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
