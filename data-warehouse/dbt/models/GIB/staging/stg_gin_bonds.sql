-- source: GIB.tq_gis.gin_bonds  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_code')  AS bon_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_ipu_code') AS bon_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_bond_no') AS bon_bond_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immigrant_name') AS bon_immigrant_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_obligor') AS bon_obligor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obligor_addrs') AS obligor_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immigrant_addrs') AS bon_immigrant_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immigrant_town') AS bon_immigrant_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immigrant_country') AS bon_immigrant_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_obligor_town') AS bon_obligor_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_obligor_country') AS bon_obligor_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immig_type') AS bon_immig_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_obl_type') AS bon_obl_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_bond_amount') AS bon_bond_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_type') AS bon_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_employer') AS bon_employer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_qr_code') AS bon_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_qsr_code') AS bon_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_contract_date') AS bon_contract_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_signs') AS bon_signs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_title') AS bon_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_contract_details') AS bon_contract_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_sub_contractor') AS bon_sub_contractor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immig_bank') AS bon_immig_bank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immig_bank_branch') AS bon_immig_bank_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_immig_bank_account') AS bon_immig_bank_account,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_bnk_code') AS bon_bnk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bon_bbr_code') AS bon_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bon_employer_addrs') AS bon_employer_addrs,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bonds'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
