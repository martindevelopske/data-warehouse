-- source: stg_gin_occupier_option  pk: oco_code
SELECT
  oco_code,
  oco_ipu_code,
  oco_qr_code,
  oco_desc,
  oco_limit,
  oco_item_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oco_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_occupier_option') }}
ORDER BY oco_code, valid_from
