-- source: GIB.tq_gis.gin_policy_facre_setup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_code') AS pfcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_pol_batch_no') AS pfcs_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_agn_code') AS pfcs_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_agn_sht_desc') AS pfcs_agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_amt_or_rate') AS pfcs_amt_or_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_rate') AS pfcs_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_accepted') AS pfcs_accepted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_accepted_date') AS pfcs_accepted_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_comm_rate') AS pfcs_comm_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_mngment_type') AS pfcs_mngment_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_mngment_value') AS pfcs_mngment_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_reins_tax_type') AS pfcs_reins_tax_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_reins_tax_value') AS pfcs_reins_tax_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_override_prem') AS pfcs_override_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pfcs_override_type') AS pfcs_override_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_override_prem_amt') AS pfcs_override_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_override_value') AS pfcs_override_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pfcs_intermediary_code') AS pfcs_intermediary_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_facre_setup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
