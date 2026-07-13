-- source: GIB.tq_gis.gin_quot_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_code')   AS qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_pro_code') AS qp_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_pro_sht_desc') AS qp_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_wef_date') AS qp_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_wet_date') AS qp_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_quot_code') AS qp_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_quot_no') AS qp_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_quot_revision_no') AS qp_quot_revision_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_total_si') AS qp_total_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_premium') AS qp_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_comm')   AS qp_comm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_remarks') AS qp_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_fap')    AS qp_fap,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_status') AS qp_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_binder') AS qp_binder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_bind_code') AS qp_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_sub_comm_amt') AS qp_sub_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_agn_code') AS qp_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_agnt_sht_desc') AS qp_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_mktr_com_amt') AS qp_mktr_com_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_converted') AS qp_converted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qp_lta_comm_amt') AS qp_lta_comm_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_quick_quote') AS qp_quick_quote,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_quot_time') AS qp_quot_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qp_complete') AS qp_complete,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
