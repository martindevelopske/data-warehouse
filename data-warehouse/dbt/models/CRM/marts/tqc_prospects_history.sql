-- source: stg_tqc_prospects  pk: prs_code
SELECT
  prs_code,
  prs_surname,
  prs_physical_addrs,
  prs_postal_addrs,
  prs_other_names,
  prs_tel_no,
  prs_mobile_no,
  prs_email_addrs,
  prs_id_reg_no,
  prs_dob,
  prs_pin,
  prs_twn_code,
  prs_cou_code,
  prs_postal_code,
  prs_lds_code,
  prs_type,
  prs_contact,
  prs_contact_tel,
  prs_clnt_type,
  prs_extsys_code,
  prs_company_name,
  prs_converted,
  prs_mode_of_identity,
  prs_org_code,
  prs_created_date,
  prs_created_by,
  prs_modified_by,
  prs_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_prospects') }}
ORDER BY prs_code, valid_from
