-- source: stg_gin_web_vehicle_reg_regex  pk: vehicle_regex_code
SELECT
  vehicle_regex_code,
  regex_scl_code,
  regex,
  placeholder,
  call_ims,
  min_seat,
  max_seat,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vehicle_regex_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_vehicle_reg_regex') }}
ORDER BY vehicle_regex_code, valid_from
