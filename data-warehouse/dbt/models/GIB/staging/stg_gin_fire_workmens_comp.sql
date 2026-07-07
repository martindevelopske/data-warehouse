-- source: GIB.tq_gis.gin_fire_workmens_comp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_number_employed') AS fwc_number_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fwc_workmen_type') AS fwc_workmen_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_ipp_code') AS fwc_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_ipu_code') AS fwc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_code')  AS fwc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_amt')   AS fwc_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_itemno') AS fwc_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fwc_position') AS fwc_position,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_qr_code') AS fwc_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fwc_qsr_code') AS fwc_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fire_workmens_comp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
