-- source: GIB.tq_gis.gin_car_risks_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_code') AS gcrs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_ipu_code') AS gcrs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcrs_risk') AS gcrs_risk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_indemnity_limit') AS gcrs_indemnity_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcrs_deductibles') AS gcrs_deductibles,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcrs_deductible') AS gcrs_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_itemno') AS gcrs_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_qr_code') AS gcrs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrs_qsr_code') AS gcrs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_risks_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
