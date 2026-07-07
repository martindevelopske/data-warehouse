-- source: stg_gin_loss_mach_other_dtls_sch  pk: lmo_code
SELECT
  lmo_code,
  lmo_ipu_code,
  lmo_sub_matter,
  lmo_si_amt,
  lmo_time_excess,
  lmo_qr_code,
  lmo_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lmo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_loss_mach_other_dtls_sch') }}
ORDER BY lmo_code, valid_from
