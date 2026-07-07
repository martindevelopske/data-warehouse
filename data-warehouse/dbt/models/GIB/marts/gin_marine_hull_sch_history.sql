-- source: stg_gin_marine_hull_sch  pk: mhs_code
SELECT
  mhs_code,
  mhs_ipu_code,
  mhs_reg_no,
  mhs_value,
  mhs_made,
  mhs_dock_port,
  mhs_capacity,
  mhs_passangers,
  mhs_maintainance,
  mhs_yr_mfctr,
  mhs_use,
  mhs_owner,
  mhs_weight_vessel,
  mhs_qr_code,
  mhs_qsr_code,
  mhs_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mhs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_marine_hull_sch') }}
ORDER BY mhs_code, valid_from
