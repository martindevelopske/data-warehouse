-- source: GIB.tq_gis.gin_dp_risk_desc_shc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_code')  AS drd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drd_name') AS drd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drd_location') AS drd_location,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_building_type') AS drd_building_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_room_count') AS drd_room_count,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_property_use') AS drd_property_use,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_building_material_roof') AS drd_building_material_roof,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_qr_code') AS drd_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_building_material_walls') AS drd_building_material_walls,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_floor_count') AS drd_floor_count,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_monthly_income') AS drd_monthly_income,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_interested_party') AS drd_interested_party,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drd_lr_number') AS drd_lr_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_content_value') AS drd_content_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_total_employees') AS drd_total_employees,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_annual_earnings') AS drd_annual_earnings,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_maximum_monthly_wage') AS drd_maximum_monthly_wage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_most_expensive') AS drd_most_expensive,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drd_ipu_code') AS drd_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dp_risk_desc_shc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
