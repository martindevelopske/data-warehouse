-- source: stg_cfc_all_policis_c1  pk: cfcpolicy
SELECT
  cfcpolicy,
  surname,
  othernames,
  prp_sht_desc,
  pobox,
  prp_town,
  new_postcode,
  gender,
  inceptdt,
  paidto,
  paytyp,
  annualprem,
  semiannprem,
  qrtlyprem,
  monthprem,
  si,
  agent,
  plancode,
  planname,
  inload,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cfcpolicy ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_all_policis_c1') }}
ORDER BY cfcpolicy, valid_from
