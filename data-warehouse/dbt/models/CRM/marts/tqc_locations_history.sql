-- source: stg_tqc_locations  pk: loc_code
SELECT
  loc_code,
  loc_twn_code,
  loc_sht_desc,
  loc_name,
  loc_landmark,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY loc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_locations') }}
ORDER BY loc_code, valid_from
