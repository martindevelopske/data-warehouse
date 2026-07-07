-- source: GIB.tq_gis.gin_pol_class_related_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcrr_code') AS pcrr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pcrr_rel_pol_no') AS pcrr_rel_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pcrr_risk_type') AS pcrr_risk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pcrr_pol_policy_no') AS pcrr_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pcrr_pol_ren_endos_no') AS pcrr_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcrr_pol_batch_no') AS pcrr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcrr_rein_rate') AS pcrr_rein_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcrr_tot_rel_risk_amt') AS pcrr_tot_rel_risk_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_class_related_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
