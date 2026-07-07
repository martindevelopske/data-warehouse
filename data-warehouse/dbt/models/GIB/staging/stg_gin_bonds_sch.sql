-- source: GIB.tq_gis.gin_bonds_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bs_code')   AS bs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bs_subject') AS bs_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bs_wordings') AS bs_wordings,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bs_ipu_code') AS bs_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bs_pol_batch_no') AS bs_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bs_template') AS bs_template,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bs_qr_code') AS bs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bs_qsr_code') AS bs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bonds_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
