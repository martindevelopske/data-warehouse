-- source: GIB.tq_gis.gin_rnspl99s1orientp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no_') AS pol_policy_no_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_client_sht_dsc') AS pol_client_sht_dsc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_details') AS pol_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_agn_sht_desc') AS pol_agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_from') AS pol_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_to')   AS pol_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_renewal') AS pol_renewal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_stamp') AS pol_stamp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_sum_insured') AS pol_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_premiu') AS pol_premiu,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_clnt_name') AS pol_clnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_status') AS pol_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load')     AS load,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_remarks') AS load_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_code') AS brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_brn_sht_desc') AS pol_brn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pro_sht_desc') AS pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'a_pol_prp_code') AS a_pol_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_inception_dt') AS pol_inception_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_inception_uwyr') AS pol_inception_uwyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltype')  AS poltype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_commission_allowed') AS pol_commission_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_coinsurance') AS pol_coinsurance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_cur_code') AS pol_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_cur_symbol') AS pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_trans_eff_wet') AS pol_trans_eff_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_pol_no') AS new_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_agn_code') AS new_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rnspl99s1orientp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
