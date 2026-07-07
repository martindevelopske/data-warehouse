-- source: GIB.tq_gis.gin_crops_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crp_code')  AS crp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crp_ipu_code') AS crp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_identification') AS crp_identification,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_breed') AS crp_breed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_age')  AS crp_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_sex')  AS crp_sex,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crp_market_value') AS crp_market_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crp_qr_code') AS crp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crp_qsr_code') AS crp_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_average') AS crp_average,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crp_peril_covered') AS crp_peril_covered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_crops_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
