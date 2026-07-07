-- source: stg_cfc_pol_client  pk: prp_code
SELECT
  prp_code,
  surname,
  othernames,
  prp_sht_desc,
  pobox,
  prp_postal_code,
  prp_postal_name,
  prp_town,
  prp_country,
  gender,
  inceptdt,
  renewdt,
  tob,
  paytyp,
  si,
  totprem,
  paidto,
  pdt,
  premium,
  telno,
  heripdt,
  heripolicy,
  heriagent,
  heripdtcd,
  heriprp_code,
  heribatch_no,
  heriendosno,
  heripolinno,
  loaded,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_pol_client') }}
ORDER BY prp_code, valid_from
