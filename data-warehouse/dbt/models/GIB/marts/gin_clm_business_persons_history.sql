-- source: stg_gin_clm_business_persons  pk: cbp_code
SELECT
  cbp_code,
  cbp_id_no,
  cbp_address,
  cbp_tel,
  cbp_mobile_no,
  cbp_email,
  cbp_type,
  cbp_zip,
  cbp_town,
  cbp_cou_code,
  cbp_name,
  cpb_pin,
  cbp_bbr_code,
  cbp_bank_acc_no,
  cbp_bbr_swift_code,
  cbp_cld_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cbp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_business_persons') }}
ORDER BY cbp_code, valid_from
