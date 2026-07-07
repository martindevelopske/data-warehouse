-- source: stg_perils_cleanup_table  pk: peril_cleanup_code
SELECT
  peril_cleanup_code,
  peril_cleanup_class,
  peril_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY peril_cleanup_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_perils_cleanup_table') }}
ORDER BY peril_cleanup_code, valid_from
