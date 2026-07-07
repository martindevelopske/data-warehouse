-- source: GIB.tq_gis.gin_quick_marine_cert_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmsc_code') AS gmsc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmsc_ipu_code') AS gmsc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_at_from') AS gmsc_at_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_to')  AS gmsc_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_vessel') AS gmsc_vessel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_port_of_loading') AS gmsc_port_of_loading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_port_of_discharge') AS gmsc_port_of_discharge,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_transhipping') AS gmsc_transhipping,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_goods_desc') AS gmsc_goods_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_marks_numbers') AS gmsc_marks_numbers,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_awb_bl_n0') AS gmsc_awb_bl_n0,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_etd_eta') AS gmsc_etd_eta,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_basis_of_valuation') AS gmsc_basis_of_valuation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_clearing_agent') AS gmsc_clearing_agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_mar_cover_note_no') AS gmsc_mar_cover_note_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmsc_qr_code') AS gmsc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmsc_qsr_code') AS gmsc_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_conditions') AS gmsc_conditions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_exclusion') AS gmsc_exclusion,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_amt_words') AS gmsc_amt_words,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_issued_at') AS gmsc_issued_at,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmsc_qqtn_code') AS gmsc_qqtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_voyage_no') AS gmsc_voyage_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_clearing_agent_pin') AS gmsc_clearing_agent_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_despatch_dt') AS gmsc_despatch_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_arrival_est_dt') AS gmsc_arrival_est_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_other_parties') AS gmsc_other_parties,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmsc_ucr_code') AS gmsc_ucr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quick_marine_cert_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
