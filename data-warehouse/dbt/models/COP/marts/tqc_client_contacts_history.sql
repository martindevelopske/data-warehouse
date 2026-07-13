-- source: stg_tqc_client_contacts  pk: clco_code
SELECT
  clco_code,
  clco_clnt_code,
  clco_name,
  clco_postal_addrs,
  clco_physical_addrs,
  clco_sec_code,
  clco_wef,
  clco_wet,
  clco_clt_code,
  clco_cnct_phone,
  clco_cnct_email,
  clco_id_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clco_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_contacts') }}
ORDER BY clco_code, valid_from
