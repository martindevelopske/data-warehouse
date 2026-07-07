-- source: stg_tqc_branch_names  pk: bns_code
SELECT
  bns_code,
  bns_sht_desc,
  bns_name,
  bns_phy_addrs,
  bns_email_addrs,
  bns_post_addrs,
  bns_twn_code,
  bns_cou_code,
  bns_contact,
  bns_manager,
  bns_tel,
  bns_fax,
  bns_state_code,
  bns_acc_type,
  bns_region,
  bns_post_code,
  bns_sms_source_code,
  bns_created_by,
  bns_created_date,
  bns_modified_by,
  bns_modified_date,
  bns_email_from,
  bns_logo,
  organization_id,
  bns_organization_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bns_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_names') }}
ORDER BY bns_code, valid_from
