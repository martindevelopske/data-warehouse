-- source: stg_gin_goods_in_transit_sch  pk: gits_code
SELECT
  gits_code,
  gits_ipu_code,
  gits_goods_desc,
  gits_valuation_basis,
  gits_transit_mode,
  gits_liab_any_vehicle,
  gits_liab_any_consignment,
  gits_estimated_annual_carry,
  gits_protective_appliance,
  gits_excess,
  gits_territory,
  gits_est_annual_carry,
  gits_excess_min,
  gits_transporters_dtls,
  gits_limit_name,
  gits_other_liab_limits,
  gits_limit_name2,
  gits_other_liab_limits2,
  gits_limit_name3,
  gits_other_liab_limits3,
  gits_qr_code,
  gits_qsr_code,
  gits_cover_remarks,
  gits_cover_scope,
  gits_limit_name4,
  gits_other_liab_limits4,
  gits_limit_name5,
  gits_other_liab_limits5,
  gits_limit_name6,
  gits_limit_name7,
  gits_other_liab_limits6,
  gits_other_liab_limits7,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gits_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_goods_in_transit_sch') }}
ORDER BY gits_code, valid_from
