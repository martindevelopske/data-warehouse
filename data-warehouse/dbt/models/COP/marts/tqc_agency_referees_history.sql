-- source: stg_tqc_agency_referees  pk: aref_code
SELECT
  aref_code,
  aref_name,
  aref_physical_address,
  aref_postal_address,
  aref_twn_code,
  aref_cou_code,
  aref_email_address,
  aref_tel,
  aref_id_no,
  aref_agn_code,
  aref_agat_id,
  aref_preferred_comm_channel,
  aref_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aref_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_referees') }}
ORDER BY aref_code, valid_from
