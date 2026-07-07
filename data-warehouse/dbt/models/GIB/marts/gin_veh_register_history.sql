-- source: stg_gin_veh_register  pk: vehr_code
SELECT
  vehr_code,
  vehr_vin_chasis,
  vehr_reg_no,
  vehr_make,
  vehr_model,
  vehr_manuf_year,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vehr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_veh_register') }}
ORDER BY vehr_code, valid_from
