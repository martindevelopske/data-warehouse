-- source: GIB.tq_gis.gin_clm_salvages_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_code') AS csdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_cmb_claim_no') AS csdt_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_salvage_desc') AS csdt_salvage_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_location') AS csdt_location,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_min_bid') AS csdt_min_bid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_max_bid') AS csdt_max_bid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_sold') AS csdt_sold,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_buyer') AS csdt_buyer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_buying_price') AS csdt_buying_price,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_sale_authorised') AS csdt_sale_authorised,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_sale_trans_no') AS csdt_sale_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csdt_date') AS csdt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csdt_cbp_code') AS csdt_cbp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_salvages_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
