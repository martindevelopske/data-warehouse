-- source: GIB.tq_gis.clm_values_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_id')  AS risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'curr')     AS curr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'revisedte') AS revisedte,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rvsdamt')   AS rvsdamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paiddate') AS paiddate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paidamt')   AS paidamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcvrydte') AS rcvrydte,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcvryamt')  AS rcvryamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excessdte') AS excessdte,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excessamt') AS excessamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'salvgdte') AS salvgdte,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'salvgamt')  AS salvgamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_status') AS cmb_claim_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_values_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
