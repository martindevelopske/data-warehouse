-- source: stg_gin_temp_cert_cleanup  pk: gtc_apcd_code
SELECT
  gtc_apcd_code,
  gtc_ipu_code,
  gtc_pol_batch_no,
  gtc_pol_policy_no,
  gtc_pol_ren_endos_no,
  gtc_property_id,
  gtc_validation_rmks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtc_apcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_temp_cert_cleanup') }}
ORDER BY gtc_apcd_code, valid_from
