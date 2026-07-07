-- source: GIB.tq_gis.gin_avait_accid_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aad_code')  AS aad_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aad_apd_code') AS aad_apd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_description') AS aad_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_tempdisable_total') AS aad_tempdisable_total,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_tempdisable_partial') AS aad_tempdisable_partial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_elimin_pr_partial') AS aad_elimin_pr_partial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_elimin_pr_total') AS aad_elimin_pr_total,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_max_benefit_partial') AS aad_max_benefit_partial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_max_benefit_total') AS aad_max_benefit_total,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aad_item_no') AS aad_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_avait_accid_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
