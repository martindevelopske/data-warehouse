-- source: stg_gin_subclass_cert_types  pk: sct_ct_code
SELECT
  sct_ct_code,
  sct_scl_code,
  sct_ct_sht_desc,
  sct_covt_code,
  sct_covt_sht_desc,
  sct_report_name,
  sct_type,
  sct_wax,
  sct_acrt_code,
  sct_abt_code,
  sct_tonnage_appl,
  sct_passenger_capacity_appl,
  sct_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sct_ct_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_subclass_cert_types') }}
ORDER BY sct_ct_code, valid_from
