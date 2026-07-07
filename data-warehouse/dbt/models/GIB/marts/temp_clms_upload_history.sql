-- source: stg_temp_clms_upload  pk: cla_descn
SELECT
  cla_descn,
  scl_desc,
  claim_no,
  cmb_rejected,
  rejected_reason,
  rejected_amt,
  causation,
  intermediary,
  risk_id,
  total_reserve,
  status,
  insured,
  status_date,
  cmb_rejected_dt,
  authorised_by,
  loss_date,
  claim_date,
  ost_reserve,
  total_payments,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cla_descn ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_clms_upload') }}
ORDER BY cla_descn, valid_from
