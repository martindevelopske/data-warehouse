-- source: GIB.tq_gis.gin_voucher_details  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_cpv_voucher_no') AS voud_cpv_voucher_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_per_code') AS voud_per_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_reg_clmt_code') AS voud_reg_clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_amt')  AS voud_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_per_pt_sht_desc') AS voud_per_pt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_type') AS voud_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_per_desc') AS voud_per_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_claimant_type') AS voud_claimant_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_reg_cld_code') AS voud_reg_cld_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_coin_tot_amt') AS voud_coin_tot_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_amt_bcur') AS voud_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_coin_tot_amt_bcur') AS voud_coin_tot_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_rein_amt') AS voud_rein_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_excess_allowed') AS voud_excess_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_excess_amt') AS voud_excess_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_excess_amt_bcur') AS voud_excess_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_rein_amt_bcur') AS voud_rein_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_salv_amt') AS voud_salv_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_salv_amt_bcur') AS voud_salv_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_clmp_code') AS voud_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_code') AS voud_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'voud_novice_excess_amt') AS voud_novice_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'voud_cil') AS voud_cil,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_voucher_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
