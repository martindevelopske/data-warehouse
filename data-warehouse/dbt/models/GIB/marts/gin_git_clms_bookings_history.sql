-- source: stg_gin_git_clms_bookings  pk: gcb_code
SELECT
  gcb_code,
  gcb_origin_port,
  gcb_dest_port,
  gcb_escort,
  gcb_escort_age,
  gcb_escort_duty,
  gcb_esc_fid_pol_no,
  gcb_insurance,
  gcb_tran_freq,
  gcb_max_carried,
  gcb_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gcb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_git_clms_bookings') }}
ORDER BY gcb_code, valid_from
