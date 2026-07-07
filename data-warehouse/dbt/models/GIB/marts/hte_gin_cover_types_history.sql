-- source: stg_hte_gin_cover_types  pk: rn_
SELECT
  rn_,
  covt_downgrade_on_sus,
  covt_min_si,
  covt_code,
  covt_sht_desc,
  covt_downgrade_on_sus_to,
  covt_desc,
  covt_details,
  covt_web_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_cover_types') }}
ORDER BY rn_, valid_from
