-- source: stg_gin_pol_class_related_risks  pk: pcrr_code
SELECT
  pcrr_code,
  pcrr_rel_pol_no,
  pcrr_risk_type,
  pcrr_pol_policy_no,
  pcrr_pol_ren_endos_no,
  pcrr_pol_batch_no,
  pcrr_rein_rate,
  pcrr_tot_rel_risk_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pcrr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_class_related_risks') }}
ORDER BY pcrr_code, valid_from
