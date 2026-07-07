-- source: GIB.tq_gis.fms_chq_eftfile_dtls_090222  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_no')    AS cef_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_cqr_no') AS cef_cqr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_ref_no') AS cef_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_amount') AS cef_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_narrative') AS cef_narrative,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_bbr_ref_code') AS cef_bbr_ref_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_bnk_account') AS cef_bnk_account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_eft_data') AS cef_eft_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_other_ref_no') AS cef_other_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_use_code') AS cef_use_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_itfc_ref3') AS cef_itfc_ref3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_ref')  AS cef_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_child_cqr_no') AS cef_child_cqr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cef_iban_number') AS cef_iban_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cef_acc_cur_code') AS cef_acc_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fms_chq_eftfile_dtls_090222'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
