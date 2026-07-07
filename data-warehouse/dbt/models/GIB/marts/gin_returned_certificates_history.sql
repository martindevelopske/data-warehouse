-- source: stg_gin_returned_certificates  pk: gnr_code
SELECT
  gnr_code,
  gnr_cert_no,
  gnr_insured,
  gnr_policy_no,
  gnr_risk_id,
  gnr_wef,
  gnr_wet,
  gnr_cover_type,
  gnr_issue_date,
  gnr_risk_note,
  gnr_issued_by,
  gnr_status,
  gnr_remarks,
  gnr_processed,
  gnr_done_by,
  gnr_allocated,
  gnr_ipu_code,
  gnr_ct_sht_desc,
  gnr_ct_code,
  gnr_agc_code,
  gnr_prcsd_remarks,
  gnr_load_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gnr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_returned_certificates') }}
ORDER BY gnr_code, valid_from
