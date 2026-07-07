-- source: GIB.tq_gis.gin_eng_comp_risk_sch1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecr_code')  AS ecr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecr_ipu_code') AS ecr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecr_item_no') AS ecr_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecr_insured_loc_items') AS ecr_insured_loc_items,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecr_deductibles') AS ecr_deductibles,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecr_si_amt') AS ecr_si_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecr_qr_code') AS ecr_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecr_qsr_code') AS ecr_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_eng_comp_risk_sch1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
