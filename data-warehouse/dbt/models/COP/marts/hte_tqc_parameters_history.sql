-- source: stg_hte_tqc_parameters  pk: rn_
SELECT
  rn_,
  param_code,
  param_created_date,
  param_modified_date,
  param_org_code,
  param_created_by,
  param_desc,
  param_error_message,
  param_modified_by,
  param_name,
  param_status,
  param_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_parameters') }}
ORDER BY rn_, valid_from
