-- source: stg_gin_aviation_others_dtls_sch  pk: aod_code
SELECT
  aod_code,
  aod_ipu_pol_batch_no,
  aod_limitations_use,
  aod_geographical_limits,
  aod_authorised_pilots,
  aod_garage_capacity,
  aod_ipu_code,
  aod_clauses_appl,
  aod_member,
  aod_member_no,
  aod_authorised_driver,
  aod_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY aod_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aviation_others_dtls_sch') }}
ORDER BY aod_code, valid_from
