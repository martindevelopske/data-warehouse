-- source: stg_gin_risk_other_details  pk: rod_code
SELECT
  rod_code,
  rod_item_no,
  rod_item,
  rod_value,
  rod_ipu_code,
  rod_section,
  rod_qr_code,
  rod_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_other_details') }}
ORDER BY rod_code, valid_from
