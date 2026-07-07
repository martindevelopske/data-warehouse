-- source: stg_gin_sale_points  pk: gsp_code
SELECT
  gsp_code,
  gsp_name,
  gsp_location,
  gsp_contact_person,
  gsp_address,
  gsp_tel_no,
  gsp_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sale_points') }}
ORDER BY gsp_code, valid_from
