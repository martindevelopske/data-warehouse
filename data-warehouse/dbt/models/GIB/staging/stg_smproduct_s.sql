-- source: GIB.tq_gis.smproduct_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'product_ownerid_') AS product_ownerid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'product_ownertype_') AS product_ownertype_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'product_productid_') AS product_productid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_dependencies_') AS product_dependencies_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_sharable_') AS product_sharable_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_selected_') AS product_selected_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product_prdfile_') AS product_prdfile_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smproduct_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
