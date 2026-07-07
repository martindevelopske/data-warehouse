-- source: stg_gin_public_liab_other_dtls  pk: plsho_code
SELECT
  plsho_code,
  plsho_veh_used,
  plsho_qr_code,
  plsho_qsr_code,
  plsho_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plsho_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_public_liab_other_dtls') }}
ORDER BY plsho_code, valid_from
