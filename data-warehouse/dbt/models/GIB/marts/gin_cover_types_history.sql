-- source: stg_gin_cover_types  pk: covt_code
SELECT
  covt_code,
  covt_sht_desc,
  covt_desc,
  covt_details,
  covt_min_si,
  covt_downgrade_on_sus,
  covt_downgrade_on_sus_to,
  covt_web_sht_desc,
  covt_web_show,
  covt_version,
  covt_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY covt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cover_types') }}
ORDER BY covt_code, valid_from
