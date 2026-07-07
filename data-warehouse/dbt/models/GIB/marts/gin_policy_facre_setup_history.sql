-- source: stg_gin_policy_facre_setup  pk: pfcs_code
SELECT
  pfcs_code,
  pfcs_pol_batch_no,
  pfcs_agn_code,
  pfcs_agn_sht_desc,
  pfcs_amt_or_rate,
  pfcs_rate,
  pfcs_accepted,
  pfcs_accepted_date,
  pfcs_comm_rate,
  pfcs_mngment_type,
  pfcs_mngment_value,
  pfcs_reins_tax_type,
  pfcs_reins_tax_value,
  pfcs_override_prem,
  pfcs_override_type,
  pfcs_override_prem_amt,
  pfcs_override_value,
  pfcs_intermediary_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pfcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_facre_setup') }}
ORDER BY pfcs_code, valid_from
