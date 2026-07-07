-- source: GIB.tq_gis.gin_uw_clm_rein_risk_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_code') AS ucri_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucri_cmb_claim_no') AS ucri_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_rei_code') AS ucri_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_trt_code') AS ucri_trt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucri_trt_sht_desc') AS ucri_trt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_clt_scl_code') AS ucri_clt_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_cession_pct') AS ucri_cession_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucri_property_id') AS ucri_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_uwyr') AS ucri_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_ipu_code') AS ucri_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_ta_code') AS ucri_ta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_as_code') AS ucri_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucri_trs_code') AS ucri_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucri_trs_sht_desc') AS ucri_trs_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_uw_clm_rein_risk_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
