-- source: stg_hte_gin_interest_parties  pk: rn_
SELECT
  rn_,
  pip_code,
  pip_organization_code,
  pip_polin_code,
  pip_dob,
  pip_postal_code,
  pip_version,
  pip_brn_name,
  pip_email_addr,
  pip_name,
  pip_postal_addr,
  pip_remarks,
  pip_type,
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
FROM {{ ref('stg_hte_gin_interest_parties') }}
ORDER BY rn_, valid_from
