-- source: stg_gin_trailer_details  pk: trail_trailer_reg_no
SELECT
  trail_trailer_reg_no,
  trail_ipp_code,
  trail_ipu_code,
  trail_nof_trailer,
  trail_carry_capacity,
  trail_trailer_value,
  trail_model,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trail_trailer_reg_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trailer_details') }}
ORDER BY trail_trailer_reg_no, valid_from
