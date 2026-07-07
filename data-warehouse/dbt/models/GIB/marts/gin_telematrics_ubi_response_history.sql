-- source: stg_gin_telematrics_ubi_response  pk: tubir_code
SELECT
  tubir_code,
  tubir_policy_id,
  tubir_policy_provider,
  tubir_customer_id,
  tubir_customer_number,
  tubir_customer_name,
  tubir_policy_number,
  tubir_delv_personalid,
  tubir_device_type,
  tubir_sign_date,
  tubir_start_date,
  tubir_expiration_date,
  tubir_termination_date,
  tubir_unique_request,
  tubir_security_accepted,
  tubir_policy_status,
  tubir_customer,
  tubir_custom_pol_fields,
  tubir_vehicle_units,
  tubir_policy_type,
  tubir_response_dt,
  tubir_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tubir_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_telematrics_ubi_response') }}
ORDER BY tubir_code, valid_from
