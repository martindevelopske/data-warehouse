-- source: stg_gin_aki_returned_certificates  pk: arc_code
SELECT
  arc_code,
  arc_intermediary,
  arc_classification,
  arc_certificate_no,
  arc_reference_number,
  arc_vehicle_type,
  arc_on_behalf,
  arc_type_of_cover,
  arc_policy_holder,
  arc_policy_number,
  arc_commencing_date,
  arc_expiring_date,
  arc_registration_number,
  arc_chassis_number,
  arc_phone_number,
  arc_insured_email,
  arc_body_type,
  arc_tonnage,
  arc_licensed_to_carry,
  arc_vehicle_make,
  arc_vehicle_model,
  arc_year_of_registration,
  arc_engine_number,
  arc_sum_insured,
  arc_cancellation_date,
  arc_cancellation_reason,
  arc_status,
  arc_done_by,
  arc_issuence_allocated,
  arc_cancelled_allocated,
  arc_company_name,
  arc_no,
  arc_transaction_date,
  arc_ipu_code,
  arc_error_msg,
  arc_loaded_date,
  arc_loading_remark,
  arc_issued_by,
  arc_cert_exists,
  arc_certificate_status,
  arc_trans_updated_date,
  arc_canc_trans_refno,
  arc_aki_issuence,
  arc_aki_cancelled,
  arc_notification_sent,
  arc_sent_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY arc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aki_returned_certificates') }}
ORDER BY arc_code, valid_from
