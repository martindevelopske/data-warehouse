-- source: stg_api_web_client_rec  pk: clntw_id
SELECT
  clntw_id,
  clntw_code,
  clntw_sht_desc,
  clntw_name,
  clntw_other_names,
  clntw_id_reg_no,
  clntw_dob,
  clntw_pin,
  clntw_physical_addrs,
  clntw_postal_addrs,
  clntw_email_addrs,
  clntw_tel,
  clntw_tel2,
  clntw_status,
  clntw_fax,
  clntw_type,
  clntw_brn_code,
  clntw_request_id,
  clntw_agnt_code,
  clntw_agnt_sht_desc,
  pilw_agnt_code,
  clntw_town,
  clntw_country,
  clntw_smstel2,
  clntw_smstel,
  clntw_occupation,
  clntw_gender,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntw_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_client_rec') }}
ORDER BY clntw_id, valid_from
