-- source: GIB.tq_gis.gin_indar_matdmg_sch  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_code') AS gims_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_ipu_code') AS gims_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gims_item_no') AS gims_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gims_desc') AS gims_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_sum_insured') AS gims_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gims_deductible') AS gims_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gims_other_deductible') AS gims_other_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_declared_val') AS gims_declared_val,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_qr_code') AS gims_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gims_qsr_code') AS gims_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_indar_matdmg_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
