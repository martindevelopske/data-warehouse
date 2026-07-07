-- source: GIB.tq_gis.gin_invoice_spare_parts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'visp_code') AS visp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'visp_spt_code') AS visp_spt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'visp_cpdt_code') AS visp_cpdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'visp_cpv_voucher_no') AS visp_cpv_voucher_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'visp_amount') AS visp_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_invoice_spare_parts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
