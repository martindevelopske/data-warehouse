-- source: stg_gin_dp_risk_desc_shc  pk: drd_code
SELECT
  drd_code,
  drd_name,
  drd_location,
  drd_building_type,
  drd_room_count,
  drd_property_use,
  drd_building_material_roof,
  drd_qr_code,
  drd_building_material_walls,
  drd_floor_count,
  drd_monthly_income,
  drd_interested_party,
  drd_lr_number,
  drd_content_value,
  drd_total_employees,
  drd_annual_earnings,
  drd_maximum_monthly_wage,
  drd_most_expensive,
  drd_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY drd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dp_risk_desc_shc') }}
ORDER BY drd_code, valid_from
