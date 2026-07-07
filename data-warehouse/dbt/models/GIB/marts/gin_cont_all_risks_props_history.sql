-- source: stg_gin_cont_all_risks_props  pk: car_title_contract
SELECT
  car_title_contract,
  car_site,
  car_cou_code,
  car_town,
  car_principal,
  car_contractor_name,
  car_subcont_name,
  car_engineer,
  car_cont_desc,
  car_cntr_exp,
  car_wrk_comm,
  car_duration,
  car_fin_date,
  car_mntn_period,
  car_subcont_work,
  car_quake_intensity,
  car_dsgn_std,
  car_subsoil,
  car_grnd_water,
  car_water_body,
  car_met_conditions,
  car_storm_hazard,
  car_ipp_code,
  car_ipu_code,
  car_overtime,
  car_ot_indemnity_limit,
  car_tpl,
  car_tpl_policy,
  car_tpl_indemnity_limit,
  car_existing_buildings,
  car_existing_bldgs_insurance,
  car_bldgs_indemnity_limit,
  car_bldgs_desc,
  car_special_risks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY car_title_contract ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cont_all_risks_props') }}
ORDER BY car_title_contract, valid_from
