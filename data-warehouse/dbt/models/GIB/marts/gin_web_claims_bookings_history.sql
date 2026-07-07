-- source: stg_gin_web_claims_bookings  pk: wcb_code
SELECT
  wcb_code,
  wcb_policy_no,
  wcb_ipu_code,
  wcb_ipu_property_id,
  wcb_loss_date,
  wcb_date_notified,
  wcb_claim_estimate,
  wcb_description,
  wcb_cas_code,
  wcb_cas_sht_desc,
  wcb_agn_code,
  wcb_prepared_by,
  wcb_prepared_date,
  wcb_gis_claim_no,
  wcb_gis_import_date,
  wcb_gis_import_by,
  wcb_gis_status,
  wcb_prp_code,
  wcb_accident_location_coods,
  wcb_amount,
  wcb_booked_by,
  wcb_certno,
  wcb_claimant,
  wcb_claimantype,
  wcb_claimant_detls,
  wcb_claimant_type,
  wcb_claimnature,
  wcb_cld_code,
  wcb_clm_cause,
  wcb_dockdate,
  wcb_old_code,
  wcb_peril,
  wcb_peril_code,
  wcb_placeofloss,
  wcb_pro_code,
  wcb_ref_no,
  wcb_risk,
  wcb_vesselname,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wcb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_claims_bookings') }}
ORDER BY wcb_code, valid_from
