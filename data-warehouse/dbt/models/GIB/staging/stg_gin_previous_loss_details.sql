-- source: GIB.tq_gis.gin_previous_loss_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_from_year') AS pld_from_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_to_year') AS pld_to_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_nof_items') AS pld_nof_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_nof_losses') AS pld_nof_losses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pld_desc') AS pld_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_third_party_amt') AS pld_third_party_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_ipu_code') AS pld_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_itemno') AS pld_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_qr_code') AS pld_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pld_qsr_code') AS pld_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_previous_loss_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
