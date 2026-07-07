-- source: stg_gin_fire_industrial_props  pk: finp_code
SELECT
  finp_code,
  finp_ipp_code,
  finp_ipu_code,
  finp_business_type,
  finp_bus_addr,
  finp_bus_proces,
  finp_bus_period,
  finp_building_owner,
  finp_nof_storeys,
  finp_walls,
  finp_roof,
  finp_lr_no,
  finp_owner_occupied,
  finp_occupants,
  finp_lighted,
  finp_fire_prem,
  finp_fire_conjct,
  finp_bankrupt,
  finp_pol_assign,
  finp_stove,
  finp_stove_material,
  finp_pipe_flue,
  finp_unprotected_wood,
  finp_manuf_process,
  finp_sgoe_power,
  finp_sgoe_used,
  finp_harzadous_goods,
  finp_oil_quantity,
  finp_bldg_detached,
  finp_bldg_details,
  finp_former_addrs,
  finp_bus_inventory,
  finp_books,
  finp_books_locked,
  finp_plot_no,
  finp_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY finp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_industrial_props') }}
ORDER BY finp_code, valid_from
