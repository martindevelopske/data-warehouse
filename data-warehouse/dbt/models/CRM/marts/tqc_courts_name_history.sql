-- source: stg_tqc_courts_name  pk: ctn_code
SELECT
  ctn_code,
  ctn_sht_desc,
  ctn_name,
  ctn_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_courts_name') }}
ORDER BY ctn_code, valid_from
