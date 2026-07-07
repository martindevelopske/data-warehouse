-- source: stg_tqc_sale_points  pk: tsp_code
SELECT
  tsp_code,
  tsp_name,
  tsp_location,
  tsp_contact_person,
  tsp_address,
  tsp_tel_no,
  tsp_status,
  tsp_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sale_points') }}
ORDER BY tsp_code, valid_from
