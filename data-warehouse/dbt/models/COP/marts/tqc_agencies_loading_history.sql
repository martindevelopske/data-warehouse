-- source: stg_tqc_agencies_loading  pk: agnl_code
SELECT
  agnl_code,
  agnl_agn_act_code,
  agnl_agn_sht_desc,
  agnl_agn_name,
  agnl_agn_physical_address,
  agnl_agn_postal_address,
  agnl_agn_twn_code,
  agnl_agn_cou_code,
  agnl_agn_email_address,
  agnl_agn_contact_person,
  agnl_agn_acc_no,
  agnl_agn_credit_allowed,
  agnl_agn_date_created,
  agnl_agn_created_by,
  agnl_agn_brn_code,
  agnl_agn_runoff,
  agnl_agn_crdt_rting,
  agnl_loaded,
  agnl_system,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agnl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agencies_loading') }}
ORDER BY agnl_code, valid_from
