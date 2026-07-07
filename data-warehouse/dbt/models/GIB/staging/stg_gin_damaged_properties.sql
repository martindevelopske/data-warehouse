-- source: GIB.tq_gis.gin_damaged_properties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_code')  AS dap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_cmb_claim_no') AS dap_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_property_id') AS dap_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_item_desc') AS dap_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_purchase_dt') AS dap_purchase_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_cost_price') AS dap_cost_price,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_dam_extent') AS dap_dam_extent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_val_bfore_loss') AS dap_val_bfore_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_net_clm_amt') AS dap_net_clm_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_where_purchased') AS dap_where_purchased,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_repair_cost') AS dap_repair_cost,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_wear_tear') AS dap_wear_tear,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_owner') AS dap_owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_tpi_code') AS dap_tpi_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_interested_parties') AS dap_interested_parties,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dap_reg_clmt_code') AS dap_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dap_third_parties') AS dap_third_parties,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_damaged_properties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
