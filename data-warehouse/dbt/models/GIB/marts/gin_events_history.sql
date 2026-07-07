-- source: stg_gin_events  pk: eve_code
SELECT
  eve_code,
  eve_sht_desc,
  eve_date,
  eve_desc,
  eve_location,
  eve_cause,
  eve_type,
  eve_wef,
  eve_wet,
  eve_xas_code,
  eve_relr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eve_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_events') }}
ORDER BY eve_code, valid_from
