-- source: stg_gin_fire_dp  pk: fdp_code
SELECT
  fdp_code,
  fdp_wall,
  fdp_roof,
  fdp_storey,
  fdp_trade,
  fdp_res_type,
  fdp_occupancy,
  fdp_boarders,
  fdp_unoccupied,
  fdp_unocc_type,
  fdp_ipp_code,
  fdp_ipu_code,
  fdp_out_wall,
  fdp_out_roof,
  fdp_state_of_repair,
  fdp_security,
  fdp_other_policies,
  fdp_location,
  fdp_qr_code,
  fdp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fdp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_dp') }}
ORDER BY fdp_code, valid_from
