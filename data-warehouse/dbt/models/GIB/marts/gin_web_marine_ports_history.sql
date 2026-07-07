-- source: stg_gin_web_marine_ports  pk: port_code
SELECT
  port_code,
  port_cou_sht_desc,
  port_name,
  port_cou_code,
  port_type,
  port_sht_desc,
  port_country,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY port_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_marine_ports') }}
ORDER BY port_code, valid_from
