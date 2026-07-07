-- source: stg_gin_web_motor_comp_values  pk: wmvc_code
SELECT
  wmvc_code,
  wmvc_quot_code,
  wmcv_qp_code,
  wmcv_qr_code,
  wmcv_input_val,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wmvc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_motor_comp_values') }}
ORDER BY wmvc_code, valid_from
