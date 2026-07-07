-- source: GIB.tq_gis.gin_xol_cleaned  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'transtype') AS transtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'transno')   AS transno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netpd')     AS netpd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'netrec')    AS netrec,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_authorised') AS date_authorised,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'deductible') AS deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accrued_amt') AS accrued_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol_exptd_amt') AS xol_exptd_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_cleaned'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
