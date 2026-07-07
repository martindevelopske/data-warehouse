-- source: GIB.tq_gis.gin_pi_sche  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pise_item_no') AS pise_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pise_section') AS pise_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pise_per_claim') AS pise_per_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pise_per_period') AS pise_per_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pise_ipu_code') AS pise_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pise_excess_deduct') AS pise_excess_deduct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pise_cvr_or_ext') AS pise_cvr_or_ext,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pise_code') AS pise_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pise_qr_code') AS pise_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pise_qsr_code') AS pise_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pi_sche'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
