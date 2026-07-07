-- source: GIB.tq_gis.gin_busin_gpa_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgs_code')  AS bgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgs_ipu_code') AS bgs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_name') AS bgs_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_benefit_i') AS bgs_benefit_i,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_benefit_ii') AS bgs_benefit_ii,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_benefit_iii') AS bgs_benefit_iii,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_benefit_iv') AS bgs_benefit_iv,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_benefit_v') AS bgs_benefit_v,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bgs_age')  AS bgs_age,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgs_itemo') AS bgs_itemo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgs_qr_code') AS bgs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bgs_qsr_code') AS bgs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_gpa_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
