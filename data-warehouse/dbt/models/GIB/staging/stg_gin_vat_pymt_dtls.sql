-- source: GIB.tq_gis.gin_vat_pymt_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_code') AS vapdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_date') AS vapdt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_vat_amt') AS vapdt_vat_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_paid') AS vapdt_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_paid_chq_date') AS vapdt_paid_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_paid_chq_no') AS vapdt_paid_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_paid_vchr_no') AS vapdt_paid_vchr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_trans_no') AS vapdt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_brn_code') AS vapdt_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_prepared_by') AS vapdt_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_authorized') AS vapdt_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_authorized_by') AS vapdt_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_authorize_date') AS vapdt_authorize_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_drcr') AS vapdt_drcr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vapdt_payee') AS vapdt_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_cur_code') AS vapdt_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vapdt_chq_amt') AS vapdt_chq_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_vat_pymt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
