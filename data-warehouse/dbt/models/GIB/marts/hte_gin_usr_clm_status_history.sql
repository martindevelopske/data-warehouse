-- source: stg_hte_gin_usr_clm_status  pk: rn_
SELECT
  rn_,
  ucls_code,
  ucls_organization_code,
  ucls_review_period,
  ucls_version,
  ucls_desc,
  ucls_review_type,
  ucls_sht_desc,
  ucls_status,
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
FROM {{ ref('stg_hte_gin_usr_clm_status') }}
ORDER BY rn_, valid_from
