-- source: stg_gin_policy_rein_group_details  pk: group_session_id
SELECT
  group_session_id,
  group_exch_rate,
  group_grp_si_pcur,
  group_grp_si_tcur,
  group_grp_prem_pcur,
  group_grp_prem_tcur,
  group_trt_si_pcur,
  group_trt_si_tcur,
  group_trt_prem_pcur,
  group_trt_prem_tcur,
  group_rei_code,
  group_trt_code,
  group_trt_sht_desc,
  group_scl_code,
  group_rate,
  group_trt_comm_pcur,
  group_trt_comm_tcur,
  group_cession_pct,
  group_uwyr,
  group_pol_batch_no,
  group_acpr_code,
  group_trt_cur_symbol,
  group_prem_tax_pcur,
  group_prem_tax_tcur,
  group_comm_tax_pcur,
  group_comm_tax_tcur,
  group_ta_code,
  group_as_code,
  group_sect_code,
  group_trs_code,
  group_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY group_session_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_rein_group_details') }}
ORDER BY group_session_id, valid_from
