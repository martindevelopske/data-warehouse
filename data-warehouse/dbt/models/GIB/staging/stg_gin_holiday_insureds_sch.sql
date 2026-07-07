-- source: GIB.tq_gis.gin_holiday_insureds_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'his_code')  AS his_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'his_ipu_code') AS his_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'his_insured_names') AS his_insured_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'his_capital_si') AS his_capital_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'his_qr_code') AS his_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'his_qsr_code') AS his_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_holiday_insureds_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
