-- source: GIB.tq_gis.gin_web_binder_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwb_bind_code') AS gwb_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwb_bind_name') AS gwb_bind_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwb_insurer_code') AS gwb_insurer_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwb_apply_special_rates') AS gwb_apply_special_rates,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwb_bind_img_url') AS gwb_bind_img_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwb_binder_description') AS gwb_binder_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwb_binder_covt_code') AS gwb_binder_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwb_binder_details') AS gwb_binder_details,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_binder_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
