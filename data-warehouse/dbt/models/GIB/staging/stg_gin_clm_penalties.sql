-- source: GIB.tq_gis.gin_clm_penalties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_code') AS clpn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clpn_cmb_claim_no') AS clpn_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_ggt_trans_no') AS clpn_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_pnt_code') AS clpn_pnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clpn_pnt_sht_desc') AS clpn_pnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clpn_rate') AS clpn_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_amount') AS clpn_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clpn_remarks') AS clpn_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clpn_date') AS clpn_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_value') AS clpn_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clpn_clmp_code') AS clpn_clmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_penalties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
