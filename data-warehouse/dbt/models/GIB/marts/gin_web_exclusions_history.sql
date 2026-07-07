-- source: stg_gin_web_exclusions  pk: excl_code
SELECT
  excl_code,
  excl_narration,
  excl_scl_code,
  excl_bind_code,
  excl_app,
  excl_covt_code,
  excl_sect_code,
  excl_sect_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY excl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_exclusions') }}
ORDER BY excl_code, valid_from
