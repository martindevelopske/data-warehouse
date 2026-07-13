-- source: stg_hte_tqc_prospects  pk: rn_
SELECT
  rn_,
  prs_lds_code,
  prs_postal_code,
  created_date,
  modified_date,
  prs_code,
  prs_cou_code,
  prs_dob,
  prs_org_code,
  prs_pa_code,
  prs_twn_code,
  created_by,
  modified_by,
  prs_clnt_type,
  prs_contact,
  prs_contact_tel,
  prs_email_addrs,
  prs_id_reg_no,
  prs_mobile_no,
  prs_other_names,
  prs_physical_addrs,
  prs_pin,
  prs_postal_addrs,
  prs_surname,
  prs_tel_no,
  prs_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_prospects') }}
ORDER BY rn_, valid_from
