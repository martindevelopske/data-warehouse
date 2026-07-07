-- source: stg_gin_aviation_hull_sch  pk: ahs_ipu_code
SELECT
  ahs_ipu_code,
  ahs_reg_no,
  ahs_make,
  ahs_cubic_capacity,
  ahs_yr_manft,
  ahs_carry_capacity,
  ahs_seating_capacity,
  ahs_cock_capacity,
  ahs_value,
  ahs_body_type,
  ahs_cover_type,
  ahs_itemno,
  ahs_engine_no,
  ahs_color,
  ahs_status,
  ahs_code,
  ahs_qr_code,
  ahs_qsr_code,
  ahs_crew,
  ahs_comb_single_lmt,
  ahs_baggage,
  ahs_legal_lmt,
  ahs_serial_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ahs_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aviation_hull_sch') }}
ORDER BY ahs_ipu_code, valid_from
