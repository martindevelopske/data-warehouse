-- source: stg_geminiaserviceproviders  pk: code
SELECT
  code,
  sptype,
  description,
  name,
  idnumber,
  physicaladdr,
  postaladdr,
  towncode,
  sprphone,
  sprfax,
  spremail,
  pinno,
  vatno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaserviceproviders') }}
ORDER BY code, valid_from
