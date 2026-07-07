-- source: stg_gin_goods_transit_certs  pk: gtc_code
SELECT
  gtc_code,
  gtc_ipu_code,
  gtc_vehicle_regno,
  gtc_business_haulage,
  gtc_tonnage,
  gtc_port_lading,
  gtc_port_discharge,
  gtc_user,
  gtc_date,
  gtc_cert_no,
  gtc_wef_dt,
  gtc_wet_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_goods_transit_certs') }}
ORDER BY gtc_code, valid_from
