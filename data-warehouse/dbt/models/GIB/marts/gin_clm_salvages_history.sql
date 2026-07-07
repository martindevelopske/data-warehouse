-- source: stg_gin_clm_salvages  pk: csd_code
SELECT
  csd_code,
  csd_cmb_claim_no,
  csd_salvage_desc,
  csd_location,
  csd_buyer,
  csd_amount,
  csd_log_book_no,
  csd_chassis_no,
  csd_engine_no,
  csd_access_est_value,
  csd_sale_authorised,
  csd_trans_no,
  csd_date,
  csd_sold,
  csd_max_bid,
  csd_min_bid,
  csd_clmp_code,
  csd_loss_adjuster_est,
  csd_engineer_number,
  csd_status,
  csd_approved_value,
  csd_sal_invoice,
  csd_receipted_amount,
  csd_storage_charge,
  csd_pre_accident_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY csd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_salvages') }}
ORDER BY csd_code, valid_from
