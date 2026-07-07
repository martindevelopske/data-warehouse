-- source: stg_gin_external_clm_exp  pk: ece_prp_code
SELECT
  ece_prp_code,
  ece_insurer,
  ece_policy_no,
  ece_year,
  ece_risk_details,
  ece_loss_amt,
  ece_claim_paid,
  ece_remarks,
  ece_no_acc,
  ece_dmg_amt,
  ece_tp_amt,
  ece_other_amt,
  ece_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ece_prp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_external_clm_exp') }}
ORDER BY ece_prp_code, valid_from
