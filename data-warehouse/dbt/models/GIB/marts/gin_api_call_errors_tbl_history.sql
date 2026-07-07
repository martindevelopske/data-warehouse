-- source: stg_gin_api_call_errors_tbl  pk: ace_code
SELECT
  ace_code,
  ace_pol_policy_no,
  ace_delivery_method,
  ace_requested_device,
  ace_client_name,
  ace_client_second_name,
  ace_client_fullname,
  ace_email_address,
  ace_town,
  ace_address,
  ace_tel_no,
  ace_property_id,
  ace_model_code,
  ace_make_name,
  ace_model_name,
  ace_model_year,
  ace_motor_type,
  ace_policy_status,
  ace_renewal_date,
  ace_policy_no,
  ace_sign_date,
  ace_start_date,
  ace_termination_date,
  ace_previous_polno,
  ace_current_polno,
  ace_client_sht_desc,
  ace_transferred,
  ace_error,
  ace_error_code,
  ace_api_type,
  ace_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ace_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_api_call_errors_tbl') }}
ORDER BY ace_code, valid_from
