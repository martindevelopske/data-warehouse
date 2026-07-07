-- source: stg_gin_agency_web_clients  pk: awc_code
SELECT
  awc_code,
  awc_sht_desc,
  awc_name,
  awc_id_reg_no,
  awc_dob,
  awc_pin,
  awc_physical_addrs,
  awc_postal_addrs,
  awc_email_addrs,
  awc_status,
  awc_type,
  awc_sms_tel,
  awc_other_names,
  awc_sms_tel2,
  awc_tel2,
  awc_tel,
  awc_town,
  awc_country,
  awc_gender,
  awc_occupation,
  awc_brk_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_clients') }}
ORDER BY awc_code, valid_from
