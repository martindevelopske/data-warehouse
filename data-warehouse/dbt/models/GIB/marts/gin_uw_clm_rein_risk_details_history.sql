-- source: stg_gin_uw_clm_rein_risk_details  pk: ucri_code
SELECT
  ucri_code,
  ucri_cmb_claim_no,
  ucri_rei_code,
  ucri_trt_code,
  ucri_trt_sht_desc,
  ucri_clt_scl_code,
  ucri_cession_pct,
  ucri_property_id,
  ucri_uwyr,
  ucri_ipu_code,
  ucri_ta_code,
  ucri_as_code,
  ucri_trs_code,
  ucri_trs_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ucri_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_uw_clm_rein_risk_details') }}
ORDER BY ucri_code, valid_from
