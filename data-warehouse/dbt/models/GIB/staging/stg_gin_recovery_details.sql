-- source: GIB.tq_gis.gin_recovery_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crcvdt_code') AS crcvdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crcvdt_amount') AS crcvdt_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_date') AS crcvdt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_cmb_claim_no') AS crcvdt_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_rec_type') AS crcvdt_rec_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_recovery_desc') AS crcvdt_recovery_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_payee') AS crcvdt_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_paid') AS crcvdt_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_pay_knock') AS crcvdt_pay_knock,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crcvdt_done_by') AS crcvdt_done_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crcvdt_ggt_trans_no') AS crcvdt_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crcvdt_cpv_voucher_no') AS crcvdt_cpv_voucher_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_recovery_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
