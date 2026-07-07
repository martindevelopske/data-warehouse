-- source: stg_gin_fire_all_risks  pk: far_item_no
SELECT
  far_item_no,
  far_item_desc,
  far_item_value,
  far_ipp_code,
  far_ipu_code,
  far_code,
  far_qr_code,
  far_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY far_item_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_all_risks') }}
ORDER BY far_item_no, valid_from
