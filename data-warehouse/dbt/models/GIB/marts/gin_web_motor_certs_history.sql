-- source: stg_gin_web_motor_certs  pk: cert_no
SELECT
  cert_no,
  cer_pol_no,
  cert_clnt_name,
  cert_insured_name,
  cert_address,
  cert_tel_no,
  cert_email,
  cert_cover_type,
  cert_wef,
  cert_wet,
  cert_si,
  cert_car_reg_no,
  cert_car_make_type,
  cert_car_engine_no,
  cert_car_chasis_no,
  cert_car_yr_manu,
  cert_car_color,
  cert_printed_count,
  cert_qr_code,
  cert_printed_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cert_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_motor_certs') }}
ORDER BY cert_no, valid_from
