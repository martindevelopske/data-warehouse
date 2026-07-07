-- source: stg_gin_proposers  pk: prp_code
SELECT
  prp_code,
  prp_pin,
  prp_postal_addrs,
  prp_town,
  prp_country,
  prp_dob,
  prp_business,
  prp_tel,
  prp_email,
  prp_other_names,
  prp_surname,
  prp_type,
  prp_fax,
  prp_id_reg_no,
  prp_cou_code,
  prp_cou_sth_desc,
  prp_remarks,
  prp_tel2,
  prp_spcl_terms,
  prp_declined_prop,
  prp_increased_premium,
  prp_policy_cancelled,
  prp_acc_code,
  prp_proposer,
  prp_acc_no,
  prp_sht_desc,
  prp_domicile_countries,
  prp_done_by,
  prp_date_created,
  prp_postal_code,
  prp_postal_name,
  aon_client_id,
  prp_bank_acc_no,
  prp_bbr_code,
  prp_bbr_swift_code,
  prp_mobile_phone,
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
FROM {{ ref('stg_gin_proposers') }}
ORDER BY prp_code, valid_from
