-- source: stg_hte_tqc_account_types  pk: rn_
SELECT
  rn_,
  act_code,
  act_comm_reserve_rate,
  act_commision_levy_rate,
  act_lta_whtx_rate,
  act_max_adv_amt,
  act_overide_rate,
  act_vat_rate,
  act_wthtx_rate,
  act_created_date,
  act_max_adv_rpymt_prd,
  act_modified_date,
  act_org_code,
  act_account_type,
  act_created_by,
  act_format,
  act_id_serial_format,
  act_modified_by,
  act_no_gen_code,
  act_odl_code,
  act_rcpts_include_comm,
  act_type_id,
  act_type_sht_desc,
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
FROM {{ ref('stg_hte_tqc_account_types') }}
ORDER BY rn_, valid_from
