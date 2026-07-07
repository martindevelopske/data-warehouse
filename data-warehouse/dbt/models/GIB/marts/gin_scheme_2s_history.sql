-- source: stg_gin_scheme_2s  pk: sch2_code
SELECT
  sch2_code,
  sch2_val_rail_carr,
  sch2_val_rail_own,
  sch2_val_road_carr_veh,
  sch2_val_road_own_veh,
  sch2_value_consgn,
  sch2_goods_condition,
  sch2_ipp_code,
  sch2_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sch2_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_scheme_2s') }}
ORDER BY sch2_code, valid_from
