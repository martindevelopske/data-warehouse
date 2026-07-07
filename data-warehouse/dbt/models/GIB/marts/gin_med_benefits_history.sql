-- source: stg_gin_med_benefits  pk: mb_code
SELECT
  mb_code,
  mb_qsr_code,
  mb_qr_code,
  mb_ipu_code,
  mb_item_no,
  mb_item,
  mb_desc,
  mb_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_med_benefits') }}
ORDER BY mb_code, valid_from
