-- source: GIB.tq_gis.gin_cert_ordr_pymt_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_code') AS copd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_date') AS copd_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_copv_code') AS copd_copv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_amount') AS copd_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_payee') AS copd_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_authorized') AS copd_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_authorized_by') AS copd_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_authorized_date') AS copd_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_chq_no') AS copd_chq_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_chq_amount') AS copd_chq_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_chq_date') AS copd_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_chq_auth_by') AS copd_chq_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_remarks') AS copd_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_spr_code') AS copd_spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copd_ggt_trans_no') AS copd_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_payable') AS copd_payable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copd_vat_amount') AS copd_vat_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_ordr_pymt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
