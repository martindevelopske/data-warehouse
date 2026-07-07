-- source: stg_tqc_ports  pk: port_code
SELECT
  port_code,
  port_country_iso3,
  port_name,
  port_country_iso,
  port_type,
  port_sht_desc,
  port_country_id,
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
FROM {{ ref('stg_tqc_ports') }}
ORDER BY port_code, valid_from
