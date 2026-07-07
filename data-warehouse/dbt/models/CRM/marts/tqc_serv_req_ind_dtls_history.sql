-- source: stg_tqc_serv_req_ind_dtls  pk: srid_code
SELECT
  srid_code,
  srid_name,
  srid_telephone,
  srid_email_address,
  srid_physical_address,
  srid_id_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srid_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_serv_req_ind_dtls') }}
ORDER BY srid_code, valid_from
