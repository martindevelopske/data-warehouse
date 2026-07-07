-- source: stg_gin_plate_glass_props  pk: pgp_other_business
SELECT
  pgp_other_business,
  pgp_cause_of_breakages,
  pgp_cost_of_repair,
  pgp_ins_company,
  pgp_prev_pol_no,
  pgp_items_damgd,
  pgp_corner_street,
  pgp_cost_of_design,
  pgp_ipp_code,
  pgp_ipu_code,
  pgp_fixed_glass,
  pgp_other_fixed_glass,
  pgp_diff_addrs,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pgp_other_business ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_plate_glass_props') }}
ORDER BY pgp_other_business, valid_from
