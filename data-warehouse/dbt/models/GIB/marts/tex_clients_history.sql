-- source: stg_tex_clients  pk: clnt_code
SELECT
  clnt_code,
  clnt_brn_code,
  clnt_type,
  clnt_sht_desc,
  clnt_cntct_name_1,
  clnt_country,
  clnt_postal_addrs,
  clnt_dob,
  clnt_email_addrs,
  clnt_fax,
  clnt_name,
  clnt_gender,
  clnt_id_reg_no,
  clnt_marital_status,
  clnt_nationality_code,
  clnt_occupation,
  clnt_other_names,
  clnt_sms_tel,
  clnt_physical_addrs,
  clnt_old_accnt_no,
  clnt_street,
  clnt_surname,
  clnt_tel,
  clnt_tel2,
  clnt_pin,
  clnt_website,
  clnt_agn_code,
  clnt_twn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_clients') }}
ORDER BY clnt_code, valid_from
