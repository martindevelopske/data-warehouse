-- source: stg_hte_tqc_divisions_audit_trl  pk: rn_
SELECT
  rn_,
  daudt_code,
  daudt_created_date,
  daudt_date,
  daudt_div_code,
  daudt_modified_date,
  daudt_created_by,
  daudt_curr_status,
  daudt_modified_by,
  daudt_prev_status,
  daudt_user,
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
FROM {{ ref('stg_hte_tqc_divisions_audit_trl') }}
ORDER BY rn_, valid_from
