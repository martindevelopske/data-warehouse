-- source: stg_gin_group_pa_claim_booking  pk: gpb_code
SELECT
  gpb_code,
  gpb_cause_of_acc,
  gpb_injuries,
  gpb_prev_injuries,
  gpb_tot_disab_wet,
  gpb_tot_disab_wef,
  gpb_part_disab_wef,
  gpb_part_disab_wet,
  gpb_bed_conf_wef,
  gpb_bed_conf_wet,
  gpb_hse_conf_wef,
  gpb_hse_conf_wet,
  gpb_cmb_claim_no,
  gpb_doc_name,
  gpb_doc_addr,
  gpb_med_his,
  gpb_oth_ins_clm,
  gpb_pds_code,
  gpb_pds_sht_desc,
  gpb_doc_attendance,
  gpb_personal_doc,
  gpb_prev_occup_dtls,
  gpb_work_rest_dtls,
  gpb_capable_of_work,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gpb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_group_pa_claim_booking') }}
ORDER BY gpb_code, valid_from
