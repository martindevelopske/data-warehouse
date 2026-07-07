-- source: stg_tqc_error  pk: err_id
SELECT
  err_id,
  err_error_category_name,
  err_code,
  err_name,
  err_description,
  err_substitute_string,
  err_recommendation,
  err_created_on,
  err_created_by,
  err_changed_on,
  err_changed_by,
  err_sys_code,
  err_serrm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY err_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_error') }}
ORDER BY err_id, valid_from
