-- source: GIB.tq_gis.smproductattribute_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_productname_') AS productattribute_productname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_itfclabel_') AS productattribute_itfclabel_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_version_') AS productattribute_version_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_os_') AS productattribute_os_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'productattribute_productsize_') AS productattribute_productsize_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_prdpath_') AS productattribute_prdpath_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_parent_') AS productattribute_parent_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_visible_') AS productattribute_visible_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_open_') AS productattribute_open_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'productattribute_descr_') AS productattribute_descr_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smproductattribute_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
