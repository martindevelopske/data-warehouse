-- source: stg_gin_gis_errors  pk: gerror_code
SELECT
  gerror_code,
  gerror_module,
  gerror_object,
  gerror_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gerror_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_errors') }}
ORDER BY gerror_code, valid_from
