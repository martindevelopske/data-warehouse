-- source: GIB.tq_gis.gin_electronic_equip_sec3_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_code') AS gelss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_ipu_code') AS gelss_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_insured_item') AS gelss_insured_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_daily_limit') AS gelss_daily_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_mtly_limit') AS gelss_mtly_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_sum_insured') AS gelss_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_indemnity_prd') AS gelss_indemnity_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_time_excess') AS gelss_time_excess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_deductible_yn') AS gelss_deductible_yn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gelss_item_no') AS gelss_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_itemno') AS gelss_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_qr_code') AS gelss_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gelss_qsr_code') AS gelss_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_electronic_equip_sec3_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
