-- source: stg_gin_scheme_1s  pk: sch1_veh_reg_no
SELECT
  sch1_veh_reg_no,
  sch1_veh_make,
  sch1_type,
  sch1_carry_cap,
  sch1_man_yr,
  sch1_no_trail,
  sch1_trail_cap,
  sch1_veh_limit,
  sch1_trail_limit,
  sch1_registered_letters,
  sch1_ipp_code,
  sch1_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sch1_veh_reg_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scheme_1s') }}
ORDER BY sch1_veh_reg_no, valid_from
