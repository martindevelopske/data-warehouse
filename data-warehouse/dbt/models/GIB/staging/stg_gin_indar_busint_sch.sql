-- source: GIB.tq_gis.gin_indar_busint_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_code') AS gibs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_ipu_code') AS gibs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gibs_item_no') AS gibs_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gibs_desc') AS gibs_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_sum_insured') AS gibs_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gibs_indemnity_prd') AS gibs_indemnity_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gibs_deductible') AS gibs_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_declared_val') AS gibs_declared_val,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_qr_code') AS gibs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gibs_qsr_code') AS gibs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_indar_busint_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
