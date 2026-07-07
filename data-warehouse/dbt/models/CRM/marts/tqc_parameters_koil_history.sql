-- source: stg_tqc_parameters_koil  pk: param_code
SELECT
  param_code,
  param_name,
  param_value,
  param_status,
  param_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY param_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_parameters_koil') }}
ORDER BY param_code, valid_from
