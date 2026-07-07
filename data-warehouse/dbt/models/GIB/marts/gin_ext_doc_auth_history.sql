-- source: stg_gin_ext_doc_auth  pk: eda_ref_no
SELECT
  eda_ref_no,
  eda_entry_date,
  eda_pol_policy_no,
  eda_pol_ren_endos_no,
  eda_tob,
  eda_comm,
  eda_prem,
  eda_agnt_agent_code,
  eda_agnt_sht_desc,
  eda_entry_user,
  eda_auth_user,
  eda_auth,
  eda_auth_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eda_ref_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ext_doc_auth') }}
ORDER BY eda_ref_no, valid_from
