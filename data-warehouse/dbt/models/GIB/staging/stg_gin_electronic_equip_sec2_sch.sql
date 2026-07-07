-- source: GIB.tq_gis.gin_electronic_equip_sec2_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_code') AS geess_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_ipu_code') AS geess_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geess_insured_item') AS geess_insured_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_sum_insured') AS geess_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geess_deductible') AS geess_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geess_min_deductible') AS geess_min_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geess_deductible_yn') AS geess_deductible_yn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geess_item_no') AS geess_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_itemno') AS geess_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_qr_code') AS geess_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geess_qsr_code') AS geess_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_electronic_equip_sec2_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
