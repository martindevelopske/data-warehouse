-- source: stg_aon_client_list_mapped  pk: aonclientcode
SELECT
  aonclientcode,
  shortname,
  fullname,
  postbox,
  postcode,
  city,
  country,
  phoneno,
  faxno,
  cellphone,
  email,
  haiipolicy,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aonclientcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aon_client_list_mapped') }}
ORDER BY aonclientcode, valid_from
