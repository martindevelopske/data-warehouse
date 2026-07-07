-- source: stg_gin_gis_exceptions  pk: gge_code
SELECT
  gge_code,
  gge_exception,
  gge_check_exception,
  gge_appl_module,
  gge_exception_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gge_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gis_exceptions') }}
ORDER BY gge_code, valid_from
