-- source: stg_gin_clm_corr_activities  pk: ca_cor_code
SELECT
  ca_cor_code,
  ca_cmb_claim_no,
  ca_wef,
  ca_wet,
  ca_cra_code,
  ca_fee,
  ca_pay_date,
  ca_apco_code,
  ca_cac_code,
  ca_appointment_remarks,
  ca_actual_completion_date,
  ca_completion_remarks,
  ca_appointed_by,
  ca_per_code,
  ca_send_msg_default,
  ca_send_email_default,
  ca_sms,
  ca_email,
  ca_code,
  ca_clmp_code,
  ca_prel_actual_date,
  ca_prel_due_date,
  ca_garage,
  ca_offer_date,
  ca_main_per_code,
  ca_liab_admited,
  ca_liab_cond,
  ca_liab_adm_date,
  ca_activity_status,
  ca_coverage_area,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ca_cor_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_corr_activities') }}
ORDER BY ca_cor_code, valid_from
