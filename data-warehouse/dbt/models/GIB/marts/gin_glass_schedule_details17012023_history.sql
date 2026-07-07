-- source: stg_gin_glass_schedule_details17012023  pk: gsd_premises_desc
SELECT
  gsd_premises_desc,
  gsd_property_insured,
  gsd_indemnity_limit,
  gsd_ipu_code,
  gsd_itemno,
  gsd_qr_code,
  gsd_qsr_code,
  gsd_min_amt,
  gsd_no_squares,
  gsd_pos_glass,
  gsd_area_square,
  gsd_code,
  gsd_limit_amt,
  gsd_position_glass,
  gsd_dim_width,
  gsd_dim_height,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsd_premises_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_glass_schedule_details17012023') }}
ORDER BY gsd_premises_desc, valid_from
