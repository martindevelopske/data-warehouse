-- source: stg_ik_kyc  pk: srce_sys
SELECT
  srce_sys,
  srce_code,
  sht_desc,
  srcetyp,
  pinno,
  mpayno,
  mpaysprovider,
  mpayspreg,
  smsno,
  bankac,
  bank,
  branch,
  email,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srce_sys ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_kyc') }}
ORDER BY srce_sys, valid_from
