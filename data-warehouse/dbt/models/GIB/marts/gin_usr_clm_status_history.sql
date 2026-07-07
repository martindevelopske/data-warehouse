-- source: stg_gin_usr_clm_status  pk: ucls_code
SELECT
  ucls_code,
  ucls_desc,
  ucls_review_period,
  ucls_review_type,
  ucls_mandatory,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ucls_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_usr_clm_status') }}
ORDER BY ucls_code, valid_from
