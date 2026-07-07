-- source: stg_hte_tqc_branch_names  pk: rn_
SELECT
  rn_,
  bns_code,
  bns_cou_code,
  bns_created_date,
  bns_manager,
  bns_modified_date,
  bns_region,
  bns_state_code,
  bns_twn_code,
  organization_id,
  bns_acc_type,
  bns_contact,
  bns_created_by,
  bns_email_addrs,
  bns_email_from,
  bns_fax,
  bns_modified_by,
  bns_name,
  bns_phy_addrs,
  bns_post_addrs,
  bns_post_code,
  bns_sht_desc,
  bns_sms_source_code,
  bns_tel,
  bns_logo,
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
FROM {{ ref('stg_hte_tqc_branch_names') }}
ORDER BY rn_, valid_from
