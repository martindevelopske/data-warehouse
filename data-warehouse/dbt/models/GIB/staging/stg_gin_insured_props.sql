-- source: GIB.tq_gis.gin_insured_props  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inp_code')  AS inp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inp_pa')   AS inp_pa,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inp_alp_proposal_no') AS inp_alp_proposal_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inp_prp_code') AS inp_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inp_category') AS inp_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_insured_props'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
