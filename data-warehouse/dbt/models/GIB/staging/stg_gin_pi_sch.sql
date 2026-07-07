-- source: GIB.tq_gis.gin_pi_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pis_item_no') AS pis_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pis_section') AS pis_section,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pis_per_claim') AS pis_per_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pis_per_period') AS pis_per_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pis_ipu_code') AS pis_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pis_excess_deduct') AS pis_excess_deduct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pis_cvr_or_ext') AS pis_cvr_or_ext,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pis_code')  AS pis_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pis_qr_code') AS pis_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pi_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
