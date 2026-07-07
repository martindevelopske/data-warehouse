-- source: stg_gin_certificates14022019  pk: cer_code
SELECT
  cer_code,
  cer_cert_no,
  cer_descn,
  cer_allocation_dt,
  cer_ct_code,
  cer_ct_sht_code,
  cer_postfix,
  cer_prefix,
  cer_scl_code,
  cer_year,
  cer_cert_no_to,
  cer_lot_id,
  cer_available_from_no,
  cer_type,
  cer_cer_code,
  cer_cert_level,
  cer_usr_id,
  cer_balance,
  cer_total_allocated,
  cer_alloc_by,
  cer_status,
  cer_source_agn_code,
  cer_source_agn_sht_desc,
  cer_cto_code,
  cer_user,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cer_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_certificates14022019') }}
ORDER BY cer_code, valid_from
