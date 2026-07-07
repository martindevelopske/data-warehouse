-- source: GIB.tq_gis.gis_valuation_dtls  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_code')  AS vdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_vlt_code') AS vdt_vlt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_pol_batch_no') AS vdt_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_ipu_code') AS vdt_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_risk_id') AS vdt_risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_risk_desc') AS vdt_risk_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_initial_si') AS vdt_initial_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vlt_received') AS vlt_received,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_valuated_si') AS vdt_valuated_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_receive_dt') AS vdt_receive_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_prp_code') AS vdt_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_received') AS vdt_received,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_assment_dt') AS vdt_assment_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_action_todo') AS vdt_action_todo,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_remarks') AS vdt_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_doc_name') AS vdt_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_doc_path') AS vdt_doc_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_doc_attached') AS vdt_doc_attached,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_risk_uw_yr') AS vdt_risk_uw_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_ipu_id') AS vdt_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_val_status') AS vdt_val_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_valuation_no') AS vdt_valuation_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_prev_val_si') AS vdt_prev_val_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_val_reason_cancelled') AS vdt_val_reason_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_surv_dt') AS vdt_surv_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_memo') AS vdt_memo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_qr_code') AS vdt_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vdt_quot_code') AS vdt_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_mod_level') AS vdt_mod_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vdt_exp_comp_date') AS vdt_exp_comp_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gis_valuation_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
