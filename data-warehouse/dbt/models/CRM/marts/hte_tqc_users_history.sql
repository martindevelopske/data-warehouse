-- source: stg_hte_tqc_users  pk: rn_
SELECT
  rn_,
  usr_activated_on,
  usr_authorized_date,
  usr_brn_code,
  usr_code,
  usr_cou_code,
  usr_deactivated_on,
  usr_dep_code,
  usr_dt_created,
  usr_last_date,
  usr_org_code,
  usr_per_id,
  usr_per_rank_id,
  usr_pwd_changed,
  usr_twn_code,
  usr_wef_dt,
  usr_acct_mgr,
  usr_activated_by,
  usr_cell_phone_no,
  usr_created_by,
  usr_deleted,
  usr_email,
  usr_name,
  usr_other_phone_no,
  usr_per_rank_sht_desc,
  usr_personel_rank,
  usr_physical_addrs,
  usr_postal_code,
  usr_pwd,
  usr_status,
  usr_tel,
  usr_type,
  usr_updated_by,
  usr_username,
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
FROM {{ ref('stg_hte_tqc_users') }}
ORDER BY rn_, valid_from
