-- source: stg_gin_corr_specific_dtls  pk: csd_code
SELECT
  csd_code,
  csd_cmb_claim_no,
  csd_apco_cor_code,
  csd_surname,
  csd_other_names,
  csd_tel,
  csd_verdict,
  csd_type,
  csd_date,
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
FROM {{ ref('stg_gin_corr_specific_dtls') }}
ORDER BY csd_code, valid_from
