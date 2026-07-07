-- source: stg_gin_mach_breakdown_excess  pk: mbe_code
SELECT
  mbe_code,
  mbe_pol_batch_no,
  mbe_excess_amt,
  mbe_indemnity_period,
  mbe_time_excess,
  mbe_qr_code,
  mbe_qsr_code,
  mbe_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mbe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mach_breakdown_excess') }}
ORDER BY mbe_code, valid_from
