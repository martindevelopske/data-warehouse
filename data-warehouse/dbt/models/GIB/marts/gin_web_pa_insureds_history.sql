-- source: stg_gin_web_pa_insureds  pk: pains_code
SELECT
  pains_code,
  pains_sht_desc,
  pains_name,
  pains_other_names,
  pains_id_reg_no,
  pains_dob,
  pains_pin,
  pains_physical_addrs,
  pains_postal_addrs,
  pains_twn_code,
  pains_cou_code,
  pains_email_addrs,
  pains_tel_no,
  pains_status,
  pains_fax,
  pains_surname,
  pains_title,
  pains_zip_code,
  pains_quot_code,
  pains_qp_code,
  pains_sms_no,
  pains_gender,
  pains_passport_no,
  pains_brn_code,
  pains_occupation,
  pains_relationship,
  pains_first_name,
  pains_created_on,
  pains_created_by,
  pains_clnt_code,
  pains_qr_code,
  pains_item_no,
  pains_sch_reg_no,
  pains_stud_class,
  pains_stud_ben,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pains_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_pa_insureds') }}
ORDER BY pains_code, valid_from
