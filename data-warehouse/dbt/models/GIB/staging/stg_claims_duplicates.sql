-- source: GIB.tq_gis.claims duplicates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_code') AS cmb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_desc') AS cmb_loss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_date_time') AS cmb_loss_date_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_id') AS cmb_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'etl_load_date') AS etl_load_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims duplicates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
