-- source: stg_gin_third_party_insurers  pk: tpi_code
SELECT
  tpi_code,
  tpi_cmb_claim_no,
  tpi_insurers_name,
  tpi_third_party_name,
  tpi_limitation_period,
  tpi_expiry_date,
  tpi_recovery_date,
  tpi_amount_recovered,
  tpi_expctd_recovery,
  tpi_progress_report,
  tpi_status,
  tpi_knock,
  tpi_own_liability,
  tpi_third_party_liability,
  tpi_govt_involved,
  tpi_uninsured_loss,
  tpi_insured_loss,
  tpi_tp_address,
  tpi_tp_twn,
  tpi_tp_country,
  tpi_agn_code,
  tpi_tp_phone,
  tpi_cor_code,
  tpi_comments,
  tpi_town,
  tpi_address,
  tpi_name,
  tpi_spr_code,
  tpi_tp_twn_code,
  tpi_tp_cou_code,
  tpi_pol_no,
  tpi_vehicle_reg,
  tpi_cover_type,
  tpi_clmp_code,
  tpi_tel,
  tpi_crt_code,
  tpi_expected_rcvry_date,
  tpi_captured_date,
  tpi_captured_by,
  tpi_updated_date,
  tpi_updated_by,
  tpi_recoverable,
  tpi_nrr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tpi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_third_party_insurers') }}
ORDER BY tpi_code, valid_from
