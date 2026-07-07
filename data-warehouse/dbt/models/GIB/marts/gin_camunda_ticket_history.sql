-- source: stg_gin_camunda_ticket  pk: tckt_code
SELECT
  tckt_code,
  tckt_sys_code,
  tckt_sys_module,
  tckt_clnt_code,
  tckt_agn_code,
  tckt_pol_code,
  tckt_pol_no,
  tckt_clm_no,
  tckt_quot_code,
  tckt_by,
  tckt_date,
  tckt_process_id,
  tckt_quo_no,
  tckt_sprsa_code,
  tckt_endr_code,
  tckt_prod_type,
  tckt_to,
  tckt_remarks,
  tckt_endorsement,
  tckt_transno,
  tckt_active,
  tckt_prp_code,
  tckt_extern_ref_no,
  tckt_type,
  tckt_cla_type,
  tckt_adhoc_name,
  tckt_tran_eff_date,
  tckt_ggt_no,
  tckt_claim_trans_no,
  tckt_clam_trans_type,
  tckt_group_user,
  tckt_trans_no,
  tckt_reassigned_date,
  tckt_reassigned,
  tckt_desc,
  tckt_end_date,
  tckt_coin_from,
  tckt_coin_to,
  tckt_clnt_name,
  tckt_agn_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tckt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_camunda_ticket') }}
ORDER BY tckt_code, valid_from
