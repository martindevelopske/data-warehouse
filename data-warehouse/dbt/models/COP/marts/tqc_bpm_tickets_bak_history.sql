-- source: stg_tqc_bpm_tickets_bak  pk: tckt_code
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
FROM {{ ref('stg_tqc_bpm_tickets_bak') }}
ORDER BY tckt_code, valid_from
