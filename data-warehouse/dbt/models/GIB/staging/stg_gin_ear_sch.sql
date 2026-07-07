-- source: GIB.tq_gis.gin_ear_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ear_code')  AS ear_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ear_ipu_code') AS ear_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_item') AS ear_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ear_sum_insured') AS ear_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_deductible') AS ear_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_item_no') AS ear_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_deductible_yn') AS ear_deductible_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ear_qr_code') AS ear_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ear_qsr_code') AS ear_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_ded_item') AS ear_ded_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_indemnity_limit') AS ear_indemnity_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_manufacture_year') AS ear_manufacture_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ear_site') AS ear_site,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ear_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
