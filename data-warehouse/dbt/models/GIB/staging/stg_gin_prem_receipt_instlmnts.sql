-- source: GIB.tq_gis.gin_prem_receipt_instlmnts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_code')  AS pri_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_trans_no') AS pri_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_amt')   AS pri_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_instlmt_no') AS pri_instlmt_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_prm_code') AS pri_prm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_pol_batch_no') AS pri_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_pol_policy_no') AS pri_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_comm_rate') AS pri_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_comm_amt') AS pri_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_agnt_code') AS pri_agnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_authorised') AS pri_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_authorised_by') AS pri_authorised_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_chk_comm_rate') AS pri_chk_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_chk_comm_amt') AS pri_chk_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_chk_agen_code') AS pri_chk_agen_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_prem_tax_rate') AS pri_prem_tax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_prem_tax_amt') AS pri_prem_tax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_paid_to_date') AS pri_paid_to_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_comm_paid') AS pri_comm_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_comm_paid_date') AS pri_comm_paid_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_whdtax_rate') AS pri_whdtax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_whdtax_amt') AS pri_whdtax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_prm_receipt_no') AS pri_prm_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_prm_receipt_date') AS pri_prm_receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_drcr') AS pri_drcr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_brn_code') AS pri_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_checked') AS pri_checked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pri_source') AS pri_source,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_endos_pol_batch_no') AS pri_endos_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pri_agn_code') AS pri_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prem_receipt_instlmnts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
