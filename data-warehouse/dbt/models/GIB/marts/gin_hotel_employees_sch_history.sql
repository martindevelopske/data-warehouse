-- source: stg_gin_hotel_employees_sch  pk: hes_code
SELECT
  hes_code,
  hes_ipu_code,
  hes_item,
  hes_limit,
  hes_item_no,
  hes_qr_code,
  hes_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hes_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hotel_employees_sch') }}
ORDER BY hes_code, valid_from
