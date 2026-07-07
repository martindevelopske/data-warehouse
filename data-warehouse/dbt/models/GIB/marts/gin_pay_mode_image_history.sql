-- source: stg_gin_pay_mode_image  pk: compm_code
SELECT
  compm_code,
  compm_com_code,
  compm_image,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY compm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pay_mode_image') }}
ORDER BY compm_code, valid_from
