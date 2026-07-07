-- source: stg_evt_carrier_configuration  pk: name
SELECT
  name,
  area_code,
  phone,
  pager_type,
  protocol,
  connect_delay,
  timeout_period,
  country_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_evt_carrier_configuration') }}
ORDER BY name, valid_from
