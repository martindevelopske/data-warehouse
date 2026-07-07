-- source: stg_gin_pend_rsn  pk: prs_code
SELECT
  prs_code,
  prs_sht_desc,
  prs_desc,
  prs_lvl,
  prs_rst_sht_desc,
  prs_type,
  prs_gge_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pend_rsn') }}
ORDER BY prs_code, valid_from
