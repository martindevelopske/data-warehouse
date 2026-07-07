-- source: stg_gin_web_default_sections  pk: wds_covt_code
SELECT
  wds_covt_code,
  wds_scvts_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wds_covt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_default_sections') }}
ORDER BY wds_covt_code, valid_from
