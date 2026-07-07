-- source: GIB.tq_gis.gin_recovery_rcts290620  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_code')  AS rrc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_claim_no') AS rrc_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_recovery_type') AS rrc_recovery_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_drcr') AS rrc_drcr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_amount') AS rrc_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_received_from') AS rrc_received_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_received_by') AS rrc_received_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_receved_date') AS rrc_receved_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_remarks') AS rrc_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_rct_no') AS rrc_rct_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_brh_code') AS rrc_brh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_ggt_trans_no') AS rrc_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_proces_date') AS rrc_gis_proces_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_authorised') AS rrc_gis_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_auth_date') AS rrc_gis_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_auth_by') AS rrc_gis_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_status') AS rrc_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rrc_receipt_no') AS rrc_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_tran_type') AS rrc_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_cancelled') AS rrc_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_auth_cancel_dt') AS rrc_gis_auth_cancel_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rrc_gis_auth_cancel_by') AS rrc_gis_auth_cancel_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_recovery_rcts290620'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
