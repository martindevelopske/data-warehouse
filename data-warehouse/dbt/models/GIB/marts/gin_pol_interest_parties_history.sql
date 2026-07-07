-- source: stg_gin_pol_interest_parties  pk: pip_code
SELECT
  pip_code,
  pip_name,
  pip_remarks,
  pip_type,
  pip_brn_name,
  pip_postal_addr,
  pip_postal_code,
  pip_email_addr,
  pip_polin_code,
  pip_tel_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pip_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_interest_parties') }}
ORDER BY pip_code, valid_from
