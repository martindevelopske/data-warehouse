-- source: stg_gin_binders_backup  pk: bind_code
SELECT
  bind_code,
  bind_agnt_agent_code,
  bind_agnt_sht_desc,
  bind_wef_date,
  bind_wet_date,
  bind_scl_code,
  bind_remarks,
  bind_name,
  bind_act_code,
  bind_pro_code,
  bin_pro_sht_desc,
  bind_pro_sht_desc,
  bind_max_exposure,
  bind_contract_doc,
  bind_new_bind_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bind_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_binders_backup') }}
ORDER BY bind_code, valid_from
