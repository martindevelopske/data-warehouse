-- source: stg_hte_gin_loan_type  pk: rn_
SELECT
  rn_,
  glt_code,
  glt_organization_code,
  glt_version,
  glt_description,
  glt_sht_desc,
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
FROM {{ ref('stg_hte_gin_loan_type') }}
ORDER BY rn_, valid_from
