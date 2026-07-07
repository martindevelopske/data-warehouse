-- source: GIB.tq_gis.gin_quot_risk_section_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_code') AS qrspr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_qr_quot_code') AS qrspr_qr_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_qr_code') AS qrspr_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_scl_code') AS qrspr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_sect_code') AS qrspr_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_sect_sht_desc') AS qrspr_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_per_code') AS qrspr_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_per_sht_desc') AS qrspr_per_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_mandatory') AS qrspr_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_peril_limit') AS qrspr_peril_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_peril_type') AS qrspr_peril_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_si_or_limit') AS qrspr_si_or_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_sec_code') AS qrspr_sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_excess_type') AS qrspr_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_excess') AS qrspr_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_excess_min') AS qrspr_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_excess_max') AS qrspr_excess_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_expire_on_claim') AS qrspr_expire_on_claim,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_bind_code') AS qrspr_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_person_limit') AS qrspr_person_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_claim_limit') AS qrspr_claim_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_desc') AS qrspr_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrspr_bind_type') AS qrspr_bind_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrspr_sspr_code') AS qrspr_sspr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_risk_section_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
