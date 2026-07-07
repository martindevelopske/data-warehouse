-- source: stg_gin_theft_property_desc  pk: tpd_code
SELECT
  tpd_code,
  tpd_item_no,
  tpd_property_desc,
  tpd_property_value,
  tpd_sum_insured,
  tpd_ipu_code,
  tpd_qr_code,
  tpd_qsr_code,
  tpd_location,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_theft_property_desc') }}
ORDER BY tpd_code, valid_from
