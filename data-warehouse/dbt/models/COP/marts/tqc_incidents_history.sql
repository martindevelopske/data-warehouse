-- source: stg_tqc_incidents  pk: inc_code
SELECT
  inc_code,
  inc_brn_code,
  inc_dep_code,
  inc_inct_code,
  inc_inct_sht_desc,
  inc_date,
  inc_origin,
  inc_addressed_to,
  inc_received_by,
  inc_remarks,
  inc_pol_code,
  inc_pol_policy_no,
  inc_pol_ren_endos_no,
  inc_clm_no,
  inc_ppr_code,
  inc_mkt_prop_no,
  incc_mailed,
  inc_idep_code,
  inc_receipt_dt,
  inc_brn_from,
  inc_proposal_no,
  inc_quot_no,
  inc_sht_desc,
  inc_email_code,
  inc_sms_code,
  inc_edocs_code,
  inc_depict_code,
  inc_idep_sht_desc,
  inc_send_email,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY inc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_incidents') }}
ORDER BY inc_code, valid_from
