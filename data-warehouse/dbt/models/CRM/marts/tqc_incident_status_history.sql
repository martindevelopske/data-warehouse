-- source: stg_tqc_incident_status  pk: incs_code
SELECT
  incs_code,
  incs_inc_code,
  incs_icty_code,
  incs_icty_sht_desc,
  incs_icty_date,
  incs_icty_by,
  incs_alloc_to,
  incs_alloc_date,
  incs_referal_incs_code,
  incs_acknowledged,
  incs_exp_act_date,
  incs_escalation_date,
  incs_priority,
  incs_status,
  incs_status_date,
  incs_comments,
  incs_dep_code,
  incs_idep_code,
  incs_sys_code,
  incs_disp_date,
  incs_cheque_no,
  incs_destination,
  incs_disp_by,
  incs_cheque_amt,
  incs_cheque_payee,
  incs_from_trans,
  incs_escalate,
  incs_current_status,
  incs_cheque_date,
  incs_cheque_updt_date,
  incs_cheque_updtd_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY incs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_incident_status') }}
ORDER BY incs_code, valid_from
