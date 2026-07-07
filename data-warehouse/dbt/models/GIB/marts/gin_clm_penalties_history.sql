-- source: stg_gin_clm_penalties  pk: clpn_code
SELECT
  clpn_code,
  clpn_cmb_claim_no,
  clpn_ggt_trans_no,
  clpn_pnt_code,
  clpn_pnt_sht_desc,
  clpn_rate,
  clpn_amount,
  clpn_remarks,
  clpn_date,
  clpn_value,
  clpn_clmp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clpn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_clm_penalties') }}
ORDER BY clpn_code, valid_from
