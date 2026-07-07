-- source: GIB.tq_gis.gin_master_pol_misc_fees  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_code') AS mpofe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_mfee_code') AS mpofe_mfee_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_amount') AS mpofe_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_date') AS mpofe_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_payable') AS mpofe_payable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_prepare_by') AS mpofe_prepare_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_authorized') AS mpofe_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_authorised_date') AS mpofe_authorised_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_authorised_by') AS mpofe_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_remarks') AS mpofe_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_ggt_trans_no') AS mpofe_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_chq_status') AS mpofe_chq_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_vlt_code') AS mpofe_vlt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_cor_code') AS mpofe_cor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_cur_code') AS mpofe_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_cur_symbol') AS mpofe_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_payee') AS mpofe_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpofe_inv_no') AS mpofe_inv_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_vat_amount') AS mpofe_vat_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_wht_amount') AS mpofe_wht_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_location_code') AS mpofe_location_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_unit_code') AS mpofe_unit_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_pdl_code') AS mpofe_pdl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpofe_vattowithhold_amnt') AS mpofe_vattowithhold_amnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_master_pol_misc_fees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
