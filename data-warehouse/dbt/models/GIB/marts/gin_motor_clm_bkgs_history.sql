-- source: stg_gin_motor_clm_bkgs  pk: mcp_code
SELECT
  mcp_code,
  mcp_rdc_code,
  mcp_rdc_sht_desc,
  mcp_reg_no,
  mcp_vehicle_usage,
  mcp_nature_of_good,
  mcp_load_capacity,
  mcp_weght_of_goods,
  mcp_vehicle_on_hire,
  mcp_repair_est_cost,
  mcp_vehicle_damages,
  mcp_cmb_claim_no,
  mcp_road_condition,
  mcp_owner_permission,
  mcp_vehicle_locked,
  mcp_last_service,
  mcp_alterations,
  mcp_id_marks,
  mcp_mileage,
  mcp_date_recovered,
  mcp_owner_of_goods,
  mcp_trailer,
  mcp_trailer_load,
  mcp_veh_load,
  mcp_other_details,
  mcp_driver_statement,
  mcp_owner_statement,
  mcp_garage_details,
  mcp_passenger_details,
  mcp_driver_during_loss,
  mcp_anti_theft_device,
  mcp_hire_purchase,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mcp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_clm_bkgs') }}
ORDER BY mcp_code, valid_from
