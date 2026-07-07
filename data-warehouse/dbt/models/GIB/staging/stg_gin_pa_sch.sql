-- source: GIB.tq_gis.gin_pa_sch  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_code')  AS pas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_ipu_code') AS pas_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_benefit') AS pas_benefit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_event') AS pas_event,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_amt')  AS pas_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_item_no') AS pas_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_qr_code') AS pas_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_qsr_code') AS pas_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_coverage') AS pas_coverage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_liability_limit') AS pas_liability_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_premium') AS pas_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_pa_ttd') AS pas_pa_ttd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_pa_perm') AS pas_pa_perm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_pa_med') AS pas_pa_med,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_ben_relation') AS pas_ben_relation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_email') AS pas_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_passport_no') AS pas_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_telephone_no') AS pas_telephone_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pas_paben_code') AS pas_paben_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_id_no') AS pas_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pas_dob')  AS pas_dob,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_pa_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
