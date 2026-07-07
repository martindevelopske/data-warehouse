-- source: stg_cfc_gis_excess_load  pk: prm_pol_policy_no
SELECT
  prm_pol_policy_no,
  prm_receipt_no,
  prm_receipt_date,
  prm_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prm_pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_gis_excess_load') }}
ORDER BY prm_pol_policy_no, valid_from
