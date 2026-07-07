-- source: GIB.tq_gis.gin_car_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_code')  AS gcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_ipu_code') AS gcs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_item') AS gcs_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_sum_insured') AS gcs_sum_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_deductible') AS gcs_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_contract_title') AS gcs_contract_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_construction_site') AS gcs_construction_site,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_item_no') AS gcs_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_deductible_yn') AS gcs_deductible_yn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_item_details') AS gcs_item_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_qr_code') AS gcs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcs_qsr_code') AS gcs_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_principal_name') AS gcs_principal_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_principal_addrs') AS gcs_principal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_contrct_price') AS gcs_contrct_price,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_materials') AS gcs_materials,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_plants_machinery') AS gcs_plants_machinery,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_debril') AS gcs_debril,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcs_prof_fees') AS gcs_prof_fees,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_car_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
