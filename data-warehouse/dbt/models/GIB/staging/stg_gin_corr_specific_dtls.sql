-- source: GIB.tq_gis.gin_corr_specific_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_code')  AS csd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cmb_claim_no') AS csd_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_apco_cor_code') AS csd_apco_cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_surname') AS csd_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_other_names') AS csd_other_names,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_tel')   AS csd_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_verdict') AS csd_verdict,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_type') AS csd_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_date') AS csd_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_corr_specific_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
