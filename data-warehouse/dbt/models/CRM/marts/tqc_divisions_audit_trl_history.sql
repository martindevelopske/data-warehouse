-- source: stg_tqc_divisions_audit_trl  pk: daudt_code
SELECT
  daudt_code,
  daudt_div_code,
  daudt_date,
  daudt_prev_status,
  daudt_curr_status,
  daudt_user,
  daudt_created_by,
  daudt_created_date,
  daudt_modified_by,
  daudt_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY daudt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_divisions_audit_trl') }}
ORDER BY daudt_code, valid_from
