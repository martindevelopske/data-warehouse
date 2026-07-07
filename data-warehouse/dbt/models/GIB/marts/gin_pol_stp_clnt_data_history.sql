-- source: stg_gin_pol_stp_clnt_data  pk: psc_code
SELECT
  psc_code,
  psc_sht_desc,
  psc_surname,
  psc_other_names,
  psc_post_add,
  psc_town,
  psc_postal_code,
  psc_country,
  psc_tel1,
  psc_tel2,
  psc_fax,
  psc_agnt_clnt_id,
  psc_transfered,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY psc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_stp_clnt_data') }}
ORDER BY psc_code, valid_from
