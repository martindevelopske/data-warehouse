-- source: GIB.tq_gis.gin_facre_in_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_pol_policy_no') AS fid_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_pol_ren_endos_no') AS fid_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_pol_batch_no') AS fid_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_agnt_agent_code') AS fid_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_agnt_sht_desc') AS fid_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_prp_code') AS fid_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_sum_insured') AS fid_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_gross_rate') AS fid_gross_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_cede_comp_first_prem') AS fid_cede_comp_first_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_cede_comp_terms') AS fid_cede_comp_terms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_rein_terms') AS fid_rein_terms,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_cede_comp_gross_ret') AS fid_cede_comp_gross_ret,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_cede_comp_rein_amt') AS fid_cede_comp_rein_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_amt_perc_sum_insured') AS fid_amt_perc_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_wef')  AS fid_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_wet')  AS fid_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_code')  AS fid_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_cede_comp_policy_no') AS fid_cede_comp_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_cede_comp_term_frm') AS fid_cede_comp_term_frm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_cede_comp_term_to') AS fid_cede_comp_term_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fid_cede_company_ren_prem') AS fid_cede_company_ren_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_reins_term_to') AS fid_reins_term_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_cede_sign_dt') AS fid_cede_sign_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_primary_broker') AS fid_primary_broker,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fid_rein_terms_from') AS fid_rein_terms_from,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_facre_in_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
