-- source: stg_qd_error  pk: id
SELECT
  id,
  error_category_id,
  error_category_name,
  application_id,
  application_name,
  code,
  name,
  description,
  identifier_name,
  default_text,
  created_on,
  created_by,
  changed_on,
  changed_by,
  default_error_code,
  substitute_string,
  recommendation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_qd_error') }}
ORDER BY id, valid_from
