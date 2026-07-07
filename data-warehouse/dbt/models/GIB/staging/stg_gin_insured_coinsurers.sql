-- source: GIB.tq_gis.gin_insured_coinsurers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_code')   AS ic_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_pol_batch_no') AS ic_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_ipu_code') AS ic_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_agn_code') AS ic_coin_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_scl_code') AS ic_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_perct') AS ic_coin_perct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_coin_lead') AS ic_coin_lead,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_endos_diff_amt') AS ic_endos_diff_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_endos_commission') AS ic_endos_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_tot_endos_diff_amt') AS ic_coin_tot_endos_diff_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_tot_comm_amt') AS ic_coin_tot_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_prem') AS ic_coin_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_fee_rate') AS ic_coin_fee_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_fee_amt') AS ic_coin_fee_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_comm_rate') AS ic_coin_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_commission') AS ic_coin_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_whtx') AS ic_coin_whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_vat_amt') AS ic_coin_vat_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_mktr_com_amt') AS ic_coin_mktr_com_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_coin_other_com_charges') AS ic_coin_other_com_charges,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_insured_coinsurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
