-- source: stg_tqc_entities  pk: ent_code
SELECT
  ent_code,
  ent_sht_desc,
  ent_name,
  ent_physical_address,
  ent_postal_address,
  ent_twn_code,
  ent_cou_code,
  ent_email_address,
  ent_fax,
  ent_status,
  ent_bbr_code,
  ent_bank_acc_no,
  ent_zip,
  ent_sms_tel,
  ent_created_by,
  ent_date_created,
  ent_pin,
  ent_tel1,
  ent_acc_no,
  ent_status_remarks,
  ent_brn_code,
  ent_id_no,
  ent_tel2,
  ent_sec_code,
  ent_runoff,
  ent_old_acc_no,
  ent_title,
  ent_wef,
  ent_wet,
  ent_contact_person,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ent_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_entities') }}
ORDER BY ent_code, valid_from
