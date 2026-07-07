-- source: stg_gin_hotel_material_sch  pk: hms_code
SELECT
  hms_code,
  hms_ipu_code,
  hms_item,
  hms_si,
  hms_item_no,
  hms_qr_code,
  hms_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY hms_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_hotel_material_sch') }}
ORDER BY hms_code, valid_from
