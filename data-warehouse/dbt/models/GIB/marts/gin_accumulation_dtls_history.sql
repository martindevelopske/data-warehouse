-- source: stg_gin_accumulation_dtls  pk: accsdt_code
SELECT
  accsdt_code,
  accsdt_sza_code,
  accsdt_sza_sht_desc,
  accsdt_pro_code,
  accsdt_pro_sht_desc,
  accsdt_scl_code,
  accsdt_quz_code,
  accsdt_quz_sht_desc,
  accsdt_si_amount,
  accsdt_premium,
  accsdt_pol_batch_no,
  accsdt_pol_policy_no,
  accsdt_tran_no,
  accsdt_ipu_code,
  accsdt_sect_code,
  accsdt_year,
  accsdt_month,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accsdt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_accumulation_dtls') }}
ORDER BY accsdt_code, valid_from
