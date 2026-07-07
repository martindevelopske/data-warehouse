-- source: GIB.tq_gis.gin_tax_remmittance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_code')  AS vap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_date') AS vap_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_tax_amt') AS vap_tax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_paid') AS vap_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_paid_chq_date') AS vap_paid_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_paid_chq_no') AS vap_paid_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_prepared_by') AS vap_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_authorized') AS vap_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_authorized_by') AS vap_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_authorize_date') AS vap_authorize_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_withdrawn_by') AS vap_withdrawn_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_withdraw_date') AS vap_withdraw_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_withdrawn') AS vap_withdrawn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_dt_from') AS vap_dt_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_date_to') AS vap_date_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_tax_type') AS vap_tax_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vat_comm_amt') AS vat_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_prem_amt') AS vap_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_vapdt_code') AS vap_vapdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_agn_code') AS vap_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_dr_mtran_no') AS vap_dr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_cr_mtran_no') AS vap_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_brn_code') AS vap_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vap_payee') AS vap_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_spr_code') AS vap_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vap_vat_amt') AS vap_vat_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tax_remmittance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
