-- source: stg_load_service_providers  pk: code
SELECT
  code,
  providername,
  idnumber,
  physicaladdress,
  postaladdress,
  towncode,
  sprphone,
  sprfaxnumber,
  spremail,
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
FROM {{ ref('stg_load_service_providers') }}
ORDER BY code, valid_from
