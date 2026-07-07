-- source: GIB.tq_gis.asset_ict  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'locate')   AS locate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dept')     AS dept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_eq')  AS user_eq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_eq')  AS type_eq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mdel')     AS mdel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpusno')   AS cpusno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'buyprice')  AS buyprice,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delivery_date') AS delivery_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'supplier') AS supplier,
  JSONExtractString(if(op = 'd', before_data, after_data), 'asset_type') AS asset_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_date') AS create_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modify_date') AS modify_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by') AS modified_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'warranty_pd') AS warranty_pd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'warranty_wet') AS warranty_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'warranty_type') AS warranty_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_staff') AS user_staff,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staffno')  AS staffno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destiny')  AS destiny,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dispol_value') AS dispol_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dispol_year') AS dispol_year,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'asset_ict'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
