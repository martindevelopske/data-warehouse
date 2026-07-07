-- source: GIB.tq_gis.gin_paid_vouchers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pv_cpmt_code') AS pv_cpmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pv_cmb_claim_no') AS pv_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pv_cpn_no') AS pv_cpn_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pv_amount') AS pv_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_paid_vouchers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
