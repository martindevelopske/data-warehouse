-- source: GIB.tq_gis.gin_goods_transit_certs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_code')  AS gtc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_ipu_code') AS gtc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_vehicle_regno') AS gtc_vehicle_regno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_business_haulage') AS gtc_business_haulage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_tonnage') AS gtc_tonnage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_port_lading') AS gtc_port_lading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_port_discharge') AS gtc_port_discharge,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_user') AS gtc_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_date') AS gtc_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtc_cert_no') AS gtc_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_wef_dt') AS gtc_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gtc_wet_dt') AS gtc_wet_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_goods_transit_certs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
