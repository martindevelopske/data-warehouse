-- source: GIB.tq_gis.temp_clms_upload  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_descn') AS cla_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scl_desc') AS scl_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_rejected') AS cmb_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rejected_reason') AS rejected_reason,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rejected_amt') AS rejected_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'causation') AS causation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intermediary') AS intermediary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_id')  AS risk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_reserve') AS total_reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_date') AS status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_rejected_dt') AS cmb_rejected_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorised_by') AS authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loss_date') AS loss_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_date') AS claim_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ost_reserve') AS ost_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_payments') AS total_payments,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_clms_upload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
