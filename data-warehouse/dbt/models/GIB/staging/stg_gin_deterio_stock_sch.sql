-- source: GIB.tq_gis.gin_deterio_stock_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_code')  AS dss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_ipu_code') AS dss_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dss_item_no') AS dss_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dss_item_type') AS dss_item_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dss_max_qty') AS dss_max_qty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_chamber_nos') AS dss_chamber_nos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dss_no_claim_prd') AS dss_no_claim_prd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_si_amt') AS dss_si_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_qr_code') AS dss_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dss_qsr_code') AS dss_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_deterio_stock_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
