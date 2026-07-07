-- source: stg_gin_court_witnesses  pk: ccw_code
SELECT
  ccw_code,
  ccw_id_no,
  ccw_address,
  ccw_tel,
  ccw_mobile_no,
  ccw_email,
  ccw_cwt_code,
  ccw_zip,
  ccw_town,
  ccw_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ccw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_court_witnesses') }}
ORDER BY ccw_code, valid_from
