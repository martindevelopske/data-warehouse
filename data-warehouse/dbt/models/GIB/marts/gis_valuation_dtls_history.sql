-- source: stg_gis_valuation_dtls  pk: vdt_code
SELECT
  vdt_code,
  vdt_vlt_code,
  vdt_pol_batch_no,
  vdt_ipu_code,
  vdt_risk_id,
  vdt_risk_desc,
  vdt_initial_si,
  vlt_received,
  vdt_valuated_si,
  vdt_receive_dt,
  vdt_prp_code,
  vdt_received,
  vdt_assment_dt,
  vdt_action_todo,
  vdt_remarks,
  vdt_doc_name,
  vdt_doc_path,
  vdt_doc_attached,
  vdt_risk_uw_yr,
  vdt_ipu_id,
  vdt_val_status,
  vdt_valuation_no,
  vdt_prev_val_si,
  vdt_val_reason_cancelled,
  vdt_surv_dt,
  vdt_memo,
  vdt_qr_code,
  vdt_quot_code,
  vdt_mod_level,
  vdt_exp_comp_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY vdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gis_valuation_dtls') }}
ORDER BY vdt_code, valid_from
