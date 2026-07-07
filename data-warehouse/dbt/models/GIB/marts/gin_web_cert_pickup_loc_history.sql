-- source: stg_gin_web_cert_pickup_loc  pk: loc_code
SELECT
  loc_code,
  loc_branch_code,
  loc_branch_name,
  loc_address,
  loc_type,
  loc_qr_code,
  loc_name,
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
FROM {{ ref('stg_gin_web_cert_pickup_loc') }}
ORDER BY loc_code, valid_from
