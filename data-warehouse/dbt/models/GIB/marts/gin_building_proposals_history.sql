-- source: stg_gin_building_proposals  pk: bup_building_no
SELECT
  bup_building_no,
  bup_wall,
  bup_roof,
  bup_storey,
  bup_trade,
  bup_res_type,
  bup_occupancy,
  bup_boarders,
  bup_unoccupied,
  bup_unocc_type,
  bup_ipp_code,
  bup_ipu_code,
  bup_out_wall,
  bup_out_roof,
  bup_state_of_repair,
  bup_security,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bup_building_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_building_proposals') }}
ORDER BY bup_building_no, valid_from
