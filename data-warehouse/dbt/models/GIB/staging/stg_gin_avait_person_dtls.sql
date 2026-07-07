-- source: GIB.tq_gis.gin_avait_person_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_code')  AS apd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_ipu_code') AS apd_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_description') AS apd_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_occupation') AS apd_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_sum_insured') AS apd_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_dob_date') AS apd_dob_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_item_no') AS apd_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_proposal_date') AS apd_proposal_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_avait_person_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
