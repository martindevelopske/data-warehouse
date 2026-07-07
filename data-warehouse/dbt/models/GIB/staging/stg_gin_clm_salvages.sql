-- source: GIB.tq_gis.gin_clm_salvages  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_code')  AS csd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_cmb_claim_no') AS csd_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_salvage_desc') AS csd_salvage_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_location') AS csd_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_buyer') AS csd_buyer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_amount') AS csd_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_log_book_no') AS csd_log_book_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_chassis_no') AS csd_chassis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_engine_no') AS csd_engine_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_access_est_value') AS csd_access_est_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_sale_authorised') AS csd_sale_authorised,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_trans_no') AS csd_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_date') AS csd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_sold') AS csd_sold,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_max_bid') AS csd_max_bid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_min_bid') AS csd_min_bid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_clmp_code') AS csd_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_loss_adjuster_est') AS csd_loss_adjuster_est,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_engineer_number') AS csd_engineer_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_status') AS csd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_approved_value') AS csd_approved_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csd_sal_invoice') AS csd_sal_invoice,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_receipted_amount') AS csd_receipted_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_storage_charge') AS csd_storage_charge,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csd_pre_accident_value') AS csd_pre_accident_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_clm_salvages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
