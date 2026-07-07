-- source: GIB.tq_gis.gin_pi_sch_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pisdt_ipu_code') AS pisdt_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pisdt_employer') AS pisdt_employer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pisdt_prop_uw_date') AS pisdt_prop_uw_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pisdt_code') AS pisdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pisdt_qr_code') AS pisdt_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pisdt_year_qualif') AS pisdt_year_qualif,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pisdt_speciality_no') AS pisdt_speciality_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pisdt_specialization') AS pisdt_specialization,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pi_sch_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
