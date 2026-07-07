-- source: stg_gin_cert_type_prices  pk: ctp_code
SELECT
  ctp_code,
  ctp_ct_code,
  ctp_sht_desc,
  ctp_desc,
  ctp_prepared_by,
  ctp_amount,
  ctp_wef,
  ctp_wet,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_cert_type_prices') }}
ORDER BY ctp_code, valid_from
