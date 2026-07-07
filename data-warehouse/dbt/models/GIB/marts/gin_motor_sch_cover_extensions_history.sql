-- source: stg_gin_motor_sch_cover_extensions  pk: mce_code
SELECT
  mce_code,
  mce_ipu_code,
  mce_itemno,
  mce_description,
  mce_limit,
  mce_qsr_code,
  mce_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mce_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_sch_cover_extensions') }}
ORDER BY mce_code, valid_from
